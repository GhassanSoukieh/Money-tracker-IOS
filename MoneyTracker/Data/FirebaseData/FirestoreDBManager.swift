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
    //let dbInvites = Database.database().reference(withPath: "Users/\(User.shared.id.uuidString)/invites")
    //lazy var inviteHandlar = dbInvites.observe(.value)
    private init () {}
    
    
    func addUser(user: User){
        let userData: [String: Any] = [
            "id": user.id.uuidString,
            "userName": user.userName,
            "password": user.password,
            "token": user.userFBToken ?? "",
            "invites": user.invites
        ]
        
        db.collection("Users").document(user.id.uuidString).setData(userData) { error in
            if error != nil {
                print("Error adding user to the database", error ?? "")
            }
            
        }
    }
    
    func updateUser(user: User){
        let selecteduser = db.collection("Users").document(user.id.uuidString)
        
        
        
        selecteduser.updateData([
            "id": user.id.uuidString,
            "userName": user.userName,
            "password": user.password,
            "token": user.userFBToken ?? "",
            "invites": user.invites
        ])
    }
    
    func inviteUser(user: OtherUser, budgetId: String){
        db.collection("Users").document(user.id.uuidString).getDocument { snapshot, error in
            if error != nil {
                print ("Error fething user: ", error ?? "")
            }
            
            var currentInvites = snapshot?.data()?["invites"] as? [String] ?? []
            
            if !currentInvites.contains(budgetId){
                currentInvites.append(budgetId)
                
                let dataChanges: [String: Any] = [
                    "invites": currentInvites
                ]
                
                self.db.collection("Users").document(user.id.uuidString).setData(dataChanges, merge: true){error in
                    if error != nil {
                        print("Error sending an invite: ", error ?? "")
                    }
                    
                }
            }
        }
    }
    
    func updateInvites(user: User){
        db.collection("Users").document(user.id.uuidString).getDocument { snapshot, error in
            if error != nil {
                print ("Error fething user: ", error ?? "")
            }
            
            var currentInvites: [String] = user.invites
            
            self.db.collection("Users").document(user.id.uuidString).updateData([
                "invites": currentInvites
            ]) { error in
                if let error = error {
                    print("Error updating invites: ", error)
                } else {
                    print("Invites successfully updated")
                }
            }
        }
    }
    
    func deleteUser(userID: UUID) async throws{
        let userId = userID.uuidString
        let snapshot = try await db.collection("Users")
            .whereField("userId", isEqualTo: userId)
            .getDocuments()
        
        let budgetSnapshot = try await db.collection("Budgets")
            .whereField("userId", isEqualTo: userId)
            .getDocuments()
        
        let batch = db.batch()
        
        let documents = snapshot.documents
        let budgetDocuments = budgetSnapshot.documents
        
        if documents.isEmpty {
            print("Threre are no users with ID:", userId)
            return
        }
        
        
        for document in budgetDocuments {
            batch.deleteDocument(document.reference)
        }
        
        let userRef = db.collection("Users").document(userId)
        
        batch.deleteDocument(userRef)
        
        try await batch.commit()
    }
    
    func fetchUser(userName: String, password: String, completion: @escaping (Bool) -> Void) {
        db.collection("Users")
            .whereField("userName", isEqualTo: userName)
            .whereField("password", isEqualTo: password)
            .getDocuments { snapshot, error in
                if let error = error {
                    print("Error fetching the user:", error)
                    completion(false)
                    return
                }
                
                guard let documents = snapshot?.documents, !documents.isEmpty else {
                    print("No matching user found")
                    completion(false)
                    return
                }

                let userData = documents[0].data()
                
                guard let userId = userData["id"] as? String,
                      let userName = userData["userName"] as? String,
                      let password = userData["password"] as? String else {
                    print("Invalid user data format")
                    completion(false)
                    return
                }
                
                
                User.shared.configure(userName: userName, password: password)
                
                    Mirror(reflecting: User.shared).children.forEach { child in
                        if child.label == "id", let value = child.value as? NSObject {
                            value.setValue(userId, forKey: "id")
                        }
                    }
                
                

                let budgetGroup = DispatchGroup()
                

                self.db.collection("Budgets")
                    .whereField("userId", isEqualTo: userId)
                    .getDocuments { budgets, error in
                        if let error = error {
                            print("Error fetching budgets:", error)
                            completion(true)
                            return
                        }
                        
                        guard let budgetDocuments = budgets?.documents else {
                            print("No budgets found or error occurred")
                            completion(true)
                            return
                        }
                        

                        if budgetDocuments.isEmpty {
                            print("No budgets found for user")
                            completion(true)
                            return
                        }

                        for budget in budgetDocuments {
                            let budgetId = budget.documentID
                            print("Processing budgetId:", budgetId)
                            
                            budgetGroup.enter()
                            
                            guard let uuid = UUID(uuidString: budgetId) else {
                                print("Invalid budget ID format: \(budgetId)")
                                budgetGroup.leave()
                                continue
                            }
                            
                            FirestoreDBManager.shared.fetchBudget(budgetId: uuid) { budget in
                                if let budget = budget {
                                    User.shared.Budgets.append(budget)
                                } else {
                                    print("Failed to fetch budget with ID: \(budgetId)")
                                }
                                budgetGroup.leave()
                            }
                        }

                        budgetGroup.notify(queue: .main) {
                            User.shared.addToSwiftData()
                            completion(true)
                        }
                    }
            }
    }
    
    func checkForUser(userName: String, password: String, completion: @escaping (Bool) -> Void) {
        db.collection("Users")
            .whereField("userName", isEqualTo: userName)
            .whereField("password", isEqualTo: password)
            .getDocuments { (querySnapshot, error) in
                if let error = error {
                    print("Error checking for user: \(error)")
                    completion(false)
                } else if let querySnapshot = querySnapshot, !querySnapshot.documents.isEmpty {
                    completion(true)
                } else {
                    completion(false)
                }
            }
    }
    
    
    func fetchUsers(completion: @escaping ([OtherUser]) -> Void) {
        var users: [OtherUser] = []
        
        db.collection("Users").getDocuments { (querySnapshot, error) in
            if let error = error {
                print("Error fetching users: \(error)")
                completion([])
                return
            }
            
            let documents = querySnapshot?.documents ?? []
            documents.forEach { document in
                let data = document.data()
                let userName = data["userName"] as? String ?? "No name"
                let id = data["id"] as? String
                users.append(OtherUser(name: userName, id: UUID(uuidString: id ?? "" ) ?? UUID()))
            }
            
            completion(users)
        }
    }
    func addBudget(budget: Budget){
        let budgetData: [String: Any] = [
            "id": budget.id.uuidString,
            "budgetName": budget.budgetName,
            "monthlyIncome": budget.monthlyIncome,
            "currencyString": budget.currencyString,
            "fixedMonthlyExpenses": budget.fixedMonthlyExpenses,
            
            "userId": budget.user?.id.uuidString ?? "",
            "isShared": budget.isShared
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
    
    func updateBudget(budget: Budget){
        let selectedBudget = db.collection("Budgets").document(budget.id.uuidString)
        
        selectedBudget.updateData([
            "id": budget.id.uuidString,
            "budgetName": budget.budgetName,
            "monthlyIncome": budget.monthlyIncome,
            "currencyString": budget.currencyString,
            "fixedMonthlyExpenses": budget.fixedMonthlyExpenses,
            
            "userId": budget.user?.id.uuidString ?? "",
            "isShared": budget.isShared,
            "otherUsers": budget.otherUsers]
        ){ error in
            print ("Error editing budget", error ?? "")}
    }
    
    func deleteBudget(budgetId: UUID) async throws {
        let budgetIdString = budgetId.uuidString
        
        let snapshot = try await db.collection("Budgets")
            .whereField("id", isEqualTo: budgetIdString)
            .getDocuments()
        
        
        
        let expensesSnapshot = try await db.collection("Expenses")
            .whereField("budgetId", isEqualTo: budgetIdString)
            .getDocuments()
        
        
        
        let batch = db.batch()
        
        let documents = snapshot.documents
        
        if documents.isEmpty {
            print("No budget found with ID: \(budgetIdString)")
            return
        }
        
        let expenseDocuments = expensesSnapshot.documents
        
        if (expenseDocuments.isEmpty) {
            print("No expenses to delete for budget: \(budgetIdString)")
        }
        
        
        for expense in expenseDocuments {
            print("Deleting the expense: ", expense.documentID)
            batch.deleteDocument(expense.reference)
        }
        
        let budgetDocRef = db.collection("Budgets").document(budgetIdString)
        batch.deleteDocument(budgetDocRef)
        
        
        try await batch.commit()
        print("Successfully deleted budget and all its expenses")
    }
    
    func fetchBudget(budgetId: UUID, completion: @escaping (Budget?) -> Void){
        db.collection("Budgets").document(budgetId.uuidString).getDocument{budget, error in
            if error != nil{
                print("Error fetching the budget: ", error ?? "")
                return
            }
            
            guard
                let budgetData = budget?.data(),
                let idString = budgetData["id"] as? String,
                let id = UUID(uuidString: idString),
                let budgetName = budgetData["budgetName"] as? String,
                let monthlyIncome = budgetData["monthlyIncome"] as? Double,
                let currencyString = budgetData["currencyString"] as? String,
                let fixedMonthlyExpenses = budgetData["fixedMonthlyExpenses"] as? Double else {
                print("Error getting the budget data")
                return
            }
            
            let budget = Budget(budgetName: budgetName, monthlyIncome: monthlyIncome,
                                currency: Currency.from(string: currencyString) ?? .Dollar, id: id)
            budget.fixedMonthlyExpenses = fixedMonthlyExpenses
            budget.user = User.shared
            
            
            self.db.collection("Expenses")
                .whereField("budgetId", isEqualTo: budgetId.uuidString)
                .getDocuments{expenses, error in
                    if error != nil {
                        print("error getting expenses for budget/ budget has no expenses:", error ?? "")
                        return
                    }
                    
                    for document in expenses?.documents ?? [] {
                        
                        guard let expenseId = document.data()["id"] as? String else {
                            print("Couldn't retrieve expense id")
                            return
                        }
                        /*
                         guard
                         let expenseIdString = expenseData["id"] as? String,
                         let expenseId = UUID(uuidString: expenseIdString),
                         let name = expenseData["name"] as? String,
                         let amount = expenseData["amount"] as? Double,
                         let timestamp = expenseData["date"] as? Timestamp,
                         let categoryRaw = expenseData["categoryRaw"] as? String else{
                         print("Expense fetched data is invalie")
                         return
                         }
                         
                         let currentExpense = Expense(name: name, amount: amount, id: expenseId)
                         Mirror(reflecting: expense).children.forEach { child in
                         if child.label == "date" {
                         (child.value as? NSObject)?.setValue(timestamp.dateValue(), forKey: "date")
                         }
                         }
                         */
                        self.fetchExpense(expenseId: UUID(uuidString: expenseId)!){expense in
                            expense?.budget = budget
                            budget.expensesList.append(expense!)
                        }
                        
                    }
                    
                }
            
            //budget.addToSwiftData()
            completion(budget)
            
        }
        
    }
    
    func fetchBudgetDetails(budgetId: String,complition: @escaping (Budget) -> Void) {
        db.collection("Budget").document(budgetId).getDocument{document, error in
            let data = document?.data()
            guard let budgetName = data?["name"] as? String,
                  let budgetAmount = data?["monthlyIncome"] as? Double,
                  let currency = data?["currencyString"] as? String
                    
            else {
                print ("Error fetching the invited budget")
                return }
            let budget = Budget()
            budget.budgetName = budgetName
            budget.monthlyIncome = budgetAmount
            budget.currencyString = currency
            complition(budget)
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
            
            
            "budgetId": expense.budget?.id.uuidString ?? "",
            "paidBy": expense.paidBy]
        
        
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
    
    
    func fetchExpense(expenseId: UUID, completion: @escaping (Expense?) -> Void) {
        db.collection("Expenses")
            .document(expenseId.uuidString)
            .getDocument { document, error in
                if let error = error {
                    print("Error fetching expense: \(error)")
                    completion(nil)
                    return
                }
                
                guard
                    let document = document,
                    document.exists,
                    let expenseData = document.data(),
                    let name = expenseData["name"] as? String,
                    let amount = expenseData["amount"] as? Double,
                    let timestamp = expenseData["date"] as? Timestamp,
                    let categoryRaw = expenseData["categoryRaw"] as? String,
                    let budgetIdString = expenseData["budgetId"] as? String,
                    let budgetId = UUID(uuidString: budgetIdString) else {
                    print("Invalid expense data or document doesn't exist")
                    completion(nil)
                    return
                }
                
                let expense = Expense(name: name, amount: amount, id: expenseId)
                expense.categoryRaw = categoryRaw
                
                Mirror(reflecting: expense).children.forEach { child in
                    if child.label == "date" {
                        (child.value as? NSObject)?.setValue(timestamp.dateValue(), forKey: "date")
                    }
                }
                
                completion(expense)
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
        FirestoreDBManager.shared.updateBudget(budget: self)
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

extension User {
    func addToFirebase(){
        FirestoreDBManager.shared.addUser(user: self)
    }
    
    func deleteFromFirebase() async{
        try? await FirestoreDBManager.shared.deleteUser(userID: self.id)
    }
}
