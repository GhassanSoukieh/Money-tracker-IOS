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
        
        let userData = user.toFirestoreDictionary()
        
        db.collection("Users").document(user.id.uuidString).setData(userData) { error in
            if error != nil {
                print("Error adding user to the database", error ?? "")
            }
            
        }
        user.budgets.forEach { budget in
            self.addBudget(budget: budget)
        }
    }
    
    func updateUser(user: User){
        let selecteduser = db.collection("Users").document(user.id.uuidString)
        
        let userData = user.toFirestoreDictionary()
        
        selecteduser.updateData(userData)

    }
    
    func inviteUser(user: OtherUser, budgetId: String) {
        db.collection("Users").document(user.id.uuidString).getDocument { snapshot, error in
            if error != nil {
                print("Error fetching user: ", error ?? "")
                return
            }
            
            var currentInvites = snapshot?.data()?["invites"] as? [String] ?? []
            let currentUser = User.currentUser().id.uuidString
            
            // Check if this budget ID isn't already in the invites
            if !currentInvites.contains(budgetId) {
                currentInvites.append(budgetId)
                
                
                var currentInviteIds = snapshot?.data()?["inviteId"] as? [String] ?? []
                
                currentInviteIds.append(currentUser)
                let dataChanges: [String: Any] = [
                    "invites": currentInvites,
                    "inviteId": currentInviteIds  
                ]
                
                self.db.collection("Users").document(user.id.uuidString).setData(dataChanges, merge: true) { error in
                    if error != nil {
                        print("Error sending an invite: ", error ?? "")
                    }
                }
            }
        }
    }
    
    //Don't know if  this has to be called anymore...
    func updateInvites(user: User) {
        db.collection("Users").document(user.id.uuidString).getDocument { snapshot, error in
            if error != nil {
                print("Error fetching user: ", error ?? "")
                return
            }
            
            // Convert invites to the format used in Firestore
            let inviteIds = user.invites.map { $0.id.uuidString }
            let inviteStrings = user.invites.map { $0.inviteId }
            
            self.db.collection("Users").document(user.id.uuidString).updateData([
                UserKeys.invites.rawValue: inviteIds,
                UserKeys.inviteId.rawValue: inviteStrings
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
    
    func fetchUser(userName: String, password: String, completion: @escaping (User?) -> Void) {
        db.collection("Users")
            .whereField("userName", isEqualTo: userName)
            .whereField("password", isEqualTo: password)
            .getDocuments { snapshot, error in
                if let error = error {
                    print("Error fetching the user:", error)
                    completion(nil)
                    return
                }
                
                guard let documents = snapshot?.documents, !documents.isEmpty else {
                    print("No matching user found")
                    completion(nil)
                    return
                }

                let userData = documents[0].data()
                
                guard let user = User.fromFirestoreDictionary(userData)
                else {
                    completion(nil)
                    return
                }
                
                //UserManager.shared.login(user: user)


                let budgetGroup = DispatchGroup()
                

                self.db.collection("Budgets")
                    .whereField("userId", isEqualTo: user.id.uuidString)
                    .getDocuments { budgets, error in
                        if let error = error {
                            print("Error fetching budgets:", error)
                            completion(user)
                            return
                        }
                        
                        guard let budgetDocuments = budgets?.documents else {
                            print("No budgets found or error occurred")
                            completion(user)
                            return
                        }
                        

                        if budgetDocuments.isEmpty {
                            print("No budgets found for user")
                            completion(user)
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
                                    User.currentUser().budgets.append(budget)
                                } else {
                                    print("Failed to fetch budget with ID: \(budgetId)")
                                }
                                budgetGroup.leave()
                            }
                        }

                        budgetGroup.notify(queue: .main) {
                            User.currentUser().addToSwiftData()
                            completion(user)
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
                print (userName)
            }
            
            completion(users)
        }
    }
    func addBudget(budget: Budget){
        let budgetData = budget.toFirestoreDictionary()

        db.collection("Budgets").document(budget.id.uuidString).setData(budgetData) { error in
            print("Error adding budget to the database", error ?? "")
        }
        let batch = db.batch()
        
        for expense in budget.expensesList {
            
            let expenseRef = db.collection("Expenses").document(expense.id.uuidString)
            let expenseData = expense.toFirestoreDictionary()
            batch.setData(expenseData, forDocument: expenseRef)
        }
        
        batch.commit { error in
            print("Error adding expenses to budget", error ?? "")
        }
    }
    
    func updateBudget(budget: Budget){
        let selectedBudget = db.collection("Budgets").document(budget.id.uuidString)
        
        let budgetData = budget.toFirestoreDictionary()
        selectedBudget.updateData(budgetData){ error in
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
    
    func fetchBudget(budgetId: UUID, completion: @escaping (Budget?) -> Void) {
        db.collection("Budgets").document(budgetId.uuidString).getDocument { document, error in
            if let error = error {
                print("Error fetching the budget: ", error)
                completion(nil)
                return
            }
            
            guard let document = document, document.exists,
                  let budgetData = document.data(),
                  let budget = Budget.fromFirestoreDictionary(budgetData) else {
                print("Budget document does not exist or couldn't be parsed")
                completion(nil)
                return
            }
            
            // Fetch all expenses for this budget
            self.db.collection("Expenses")
                .whereField("budgetId", isEqualTo: budgetId.uuidString)
                .getDocuments { expensesSnapshot, error in
                    if let error = error {
                        print("Error getting expenses for budget:", error)
                        // Still return the budget without expenses
                        completion(budget)
                        return
                    }
                    
                    let dispatchGroup = DispatchGroup()
                    
                    for document in expensesSnapshot?.documents ?? [] {
                        guard let expenseId = document.data()["id"] as? String,
                              let uuid = UUID(uuidString: expenseId) else {
                            print("Couldn't retrieve expense id")
                            continue
                        }
                        
                        dispatchGroup.enter()
                        self.fetchExpense(expenseId: uuid) { expense in
                            defer { dispatchGroup.leave() }
                            
                            guard let expense = expense else {
                                print("Failed to retrieve expense")
                                return
                            }
                            
                            expense.budget = budget
                            budget.expensesList.append(expense)
                        }
                    }

                    dispatchGroup.notify(queue: .main) {
                        completion(budget)
                    }
                }
        }
    }
    
    func fetchBudgetDetails(budgetId: String,complition: @escaping (Budget?) -> Void) {
        db.collection("Budget").document(budgetId).getDocument{document, error in
            guard let data = document?.data() else {
                print("Failed to fetch data from fetchBudgetDetails")
                return
            }
            let budget = Budget.fromFirestoreDictionary(data)
            complition(budget)
        }
    }
    
    func addExpense(expense: Expense){
        let newExpenseRef = db.collection("Expenses").document()
        let expenseData = expense.toFirestoreDictionary()

        
        
        db.collection("Expenses").document(expense.id.uuidString).setData(expenseData) { error in
            print("Error adding expense to Firebase: ", error ?? "No error")
        }
    }
    
    func updateExpense(expense: Expense){
        let selectedExpense = db.collection("Expenses").document(expense.id.uuidString)
        
        selectedExpense.updateData(expense.toFirestoreDictionary()) {error in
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
                    DispatchQueue.main.async {
                        completion(nil)
                    }
                    return
                }
                
                guard let document = document, document.exists else {
                    print("Expense document does not exist for ID: \(expenseId.uuidString)")
                    DispatchQueue.main.async {
                        completion(nil)
                    }
                    return
                }
                
                guard let expenseData = document.data(),
                      let expense = Expense.expenseFromFirestoreDictionary(expenseData) else {
                    print("Failed to parse expense data for ID: \(expenseId.uuidString)")
                    DispatchQueue.main.async {
                        completion(nil)
                    }
                    return
                }
                
                DispatchQueue.main.async {
                    completion(expense)
                }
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
