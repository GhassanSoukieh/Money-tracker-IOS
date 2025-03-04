//
//  FirestoreDBManager.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-02.
//

import Foundation
import FirebaseDatabase
import FirebaseFirestore
class FirestoreDBManager {
    let ref = Database.database().reference()
    private let db = Firestore.firestore()
    static let shared = FirestoreDBManager()
    
    private init () {}
    
    
    func addUser(user: User){
        let userData: [String: Any] = [
            "id": user.id.uuidString,
            "userName": user.userName,
            "password": user.password
        ]
        
        db.collection("Users").document(user.id.uuidString).setData(userData) { error in
            print("Error adding user to the database", error ?? "")
        }
    }
    
    func editUser(user: User){
        let selecteduser = db.collection("Users").document(user.id.uuidString)
        
        selecteduser.updateData([
            "userName": user.userName,
            "password": user.password
        ])
    }
    
    func deleteUser(userID: UUID) async throws{
        let userId = userID.uuidString
        let snapshot = try await db.collection("Users")
            .whereField("userId", isEqualTo: userId)
            .getDocuments()
        
        let documents = snapshot.documents
        
        if documents.isEmpty {
            print("Threre are no users with ID:", userId)
            return
        }
        
        let batch = db.batch()
        
        for document in documents {
            batch.deleteDocument(document.reference)
        }
        
        let userRef = db.collection("Users").document(userId)
        
        batch.deleteDocument(userRef)
        
        try await batch.commit()
    }
    
    func addBudget(budget: Budget){
        let budgetData: [String: Any] = [
            "id": budget.id.uuidString,
            "budgetName": budget.budgetName,
            "monthlyIncome": budget.monthlyIncome,
            "currencyString": budget.currencyString,
            "fixedMonthlyExpenses": budget.fixedMonthlyExpenses
        ]
        
        db.collection("Budgets").document(budget.id.uuidString).setData(budgetData) { error in
            print("Error adding budget to the database", error ?? "")
        }
        let batch = db.batch()
        
        for expense in budget.expensesList {
            
            let expenseRef = db.collection("Expenses").document(expense.id.uuidString)
            let expenseData: [String: Any] = [
                "id": expense.id.uuidString,
                "name": expense.name,
                "amount": expense.amount,
                "date": Timestamp(date: expense.date),
                "categoryRaw": expense.categoryRaw,
                "budgetId": budget.id.uuidString,
                "createdAt": Timestamp()
            ]
            batch.setData(expenseData, forDocument: expenseRef)
        }
        
        batch.commit { error in
            print("Error adding expenses to budget", error ?? "")
        }
    }
    
    func editBudget(budget: Budget){
        let selectedBudget = db.collection("Budgets").document(budget.id.uuidString)
        
        selectedBudget.updateData([
            "budgetName": budget.budgetName,
            "monthlyIncome": budget.monthlyIncome,
            "currencyString": budget.currencyString,
            "fixedMonthlyExpenses": budget.fixedMonthlyExpenses]
        ){ error in
            print ("Error editing budget", error ?? "")}
    }
    
    func deleteBudget(budgetId: UUID) async throws {
        let budgetIdString = budgetId.uuidString
        
        let snapshot = try await db.collection("Budgets")
            .whereField("budgetId", isEqualTo: budgetIdString)
            .getDocuments()
        
        let documents = snapshot.documents
        
        if documents.isEmpty {
            print("No budget found with ID: \(budgetIdString)")
            return
        }
        
        let batch = db.batch()
        
        for expense in documents {
            batch.deleteDocument(expense.reference)
        }
        
        let budgetDocRef = db.collection("Budgets").document(budgetIdString)
        batch.deleteDocument(budgetDocRef)
        
        
        try await batch.commit()
        print("Successfully deleted budget and all its expenses")
    }
    
    func fetchBudgets(){
        db.collection("Budgets").getDocuments{snapshot, error in
            var budgets: [Budget] = []
            let documents = snapshot?.documents
            for document in documents ?? [] {
                let data = document.data()
                
                guard
                    let idString = data["id"] as? String,
                    let id = UUID(uuidString: idString),
                    let budgetName = data["budgetName"] as? String,
                    let monthlyIncome = data["monthlyIncome"] as? Double,
                    let currencyString = data["currencyString"] as? String,
                    let fixedMonthlyExpenses = data["fixedMonthlyExpenses"] as? Double
                else {
                    print("Error fetching budgets from the database")
                    continue
                }
                
                let budget = Budget()
                
                //Using mirror to access the id of the budget and change it with the ID that's presented in the
                //Database for consistency, this can work only because the UUID is of type NSObject
                //and I couldn't discover another way to change the id  ;-;
                Mirror(reflecting: budget).children.forEach { child in
                    if child.label == "id" {
                        (child.value as? NSObject)?.setValue(id, forKey: "id")
                    }
                }
                
                budget.budgetName = budgetName
                budget.monthlyIncome = monthlyIncome
                budget.currencyString = currencyString
                budget.fixedMonthlyExpenses = fixedMonthlyExpenses
                
                
                //-----------------------------------------------------------------------------------------------//
                
                
                let budgetId = budget.id.uuidString
                
                self.db.collection("Expenses")
                    .whereField("budgetId", isEqualTo: budgetId)
                    .getDocuments{snapshot, error in
                        if error != nil {
                            print ("Error trying to get the expenses", error ?? "")
                            return
                        }
                        
                        guard let documents = snapshot?.documents else {
                            print("Error fetching the documents", error ?? "")
                            return
                        }
                        
                        var expenses: [Expense] = []
                        
                        for document in documents {
                            let data = document.data()
                            
                            guard
                                let idString = data["id"] as? String,
                                let id = UUID(uuidString: idString),
                                let name = data["name"] as? String,
                                let amount = data["amount"] as? Double,
                                let categoryRaw = data["categoryRaw"] as? String,
                                let timestamp = data["date"] as? Timestamp
                            else {
                                continue
                            }
                            
                            let category = Categories(rawValue: categoryRaw) ?? .other
                            let expense = Expense(name: name, amount: amount, category: category)
                            
                            //again here, we need the id, and appearently it doesn't work with time either so we have
                            //do the same with the time for it to work. This has to be done as the creation of these
                            //objectes of time, UUID have their own init with default value but thankfuly they
                            //are of type NSObject
                            Mirror(reflecting: expense).children.forEach { child in
                                if child.label == "id" {
                                    (child.value as? NSObject)?.setValue(id, forKey: "id")
                                }
                                if child.label == "date" {
                                    (child.value as? NSObject)?.setValue(timestamp.dateValue(), forKey: "date")
                                }
                            }
                            
                            expense.setBudget(budget: budget)
                            expenses.append(expense)
                            budget.expensesList.append(expense)
                            
                        }
                        
                    }
                budgets.append(budget)
            }
            budgets.forEach{budget in
                budget.addToSwiftData()
            }
        }
    }
    func addExpense(expense: Expense){
        let newExpenseRef = db.collection("Expenses").document()
        let expenseData: [String: Any] = [
            "id": expense.id.uuidString,
            "name": expense.name,
            "amount": expense.amount,
            "date": Timestamp(date: expense.date),
            "categoryRaw": expense.categoryRaw,
            "budgetId": expense.budget?.id.uuidString ?? ""]
        
        
        db.collection("Expenses").document(expense.id.uuidString).setData(expenseData) { error in
            print("Error adding expense to Firebase: ", error ?? "No error")
        }
    }
    
    func updateExpense(expense: Expense){
        let selectedExpense = db.collection("Expenses").document(expense.id.uuidString)
        
        selectedExpense.updateData([
            "name": expense.name,
            "amount": expense.amount,
            "date": Timestamp(date: expense.date),
            "categoryRaw": expense.categoryRaw,
            "budgetId": expense.budget?.id.uuidString ?? "",
        ]) {error in
            print("Error updating expense in Firestore Database:" , error ?? "No error")
        }
        
    }
    
    func deleteExpense(expenseId: UUID){
        db.collection("Expenses").document(expenseId.uuidString).delete {error in
            print ("Could not delete expense", error ?? "No error")
        }
    }
    
    func updateExpensesForBudget(budget: Budget) {
        let batch = db.batch()
        
        for expense in budget.expensesList {
            let selectedExpense = db.collection("Expenses").document(expense.id.uuidString)
            let expenseData: [String: Any] = [
                "id": expense.id.uuidString,
                "name": expense.name,
                "amount": expense.amount,
                "date": Timestamp(date: expense.date),
                "categoryRaw": expense.categoryRaw,
                "budgetId": budget.id.uuidString
            ]
            batch.setData(expenseData, forDocument: selectedExpense, merge: true)
        }
        
        batch.commit(){error in
            print ("Error updating expenses for budget: ", error ?? "")}
    }
}


extension Budget{
    func addToFirebase(){
        FirestoreDBManager.shared.addBudget(budget: self)
    }
    
    func updateToFirebase(){
        FirestoreDBManager.shared.editBudget(budget: self)
    }
    
    func deleteFromFirebase() async{
        try? await FirestoreDBManager.shared.deleteBudget(budgetId: self.id)
    }
}


extension Expense {
    func addToFirebase(){
        FirestoreDBManager.shared.addExpense(expense: self)
    }
    
    func updateToFirebase(){
        FirestoreDBManager.shared.updateExpense(expense: self)
    }
    
    func deleteFromFirebase() async{
        FirestoreDBManager.shared.deleteExpense(expenseId: self.id)
    }
}
