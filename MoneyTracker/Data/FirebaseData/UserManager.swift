//
//  UserManager.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-10.
//

import Foundation

class UserManager {
    static let shared = UserManager()
    var user : User
    
    var refreshNeeded = false
    
    private init() {
        let fetchedUsers: [User] = Container.fetchItems()
        if let hasUser = fetchedUsers.first {
            self.user = hasUser
            if self.user.isLoggedIn {
                self.login(user: self.user)
            }
        } else {
            let user = User()
            self.user = user
            user.addToSwiftData()
        }
    }
    
    func login(user: User) {
        FirestoreDBManager.shared.fetchUser(userName: user.userName, password: user.password) { fetchedUser in
            
            guard let newUser = fetchedUser else {
                print("Error: User not found or invalid credentials.")
                return
            }
            
            print(newUser.userName)
            UserManager.shared.user = newUser
            UserManager.shared.user.isLoggedIn = true
            
            if !newUser.budgets.isEmpty {
                DispatchQueue.main.async {
                    CurrentBudget.currentBudget = newUser.budgets.first
                   // CurrentBudget.configure(budget: newUser.budgets.first!)  we will see
                    
                    UserManager.shared.refreshNeeded = true
                }
            }
            
            DataHandlar.userHandlar.addItem(item: self.user)
            print ("This is my test bab" , newUser.budgets.first?.budgetName)
        }
        
        let users: [User] = Container.fetchItems()
        
        users.forEach{ user in
            print(user.userName)
        }
        
        user.budgets.forEach{ budget in
            print(budget.budgetName)
        }
    }
    
    func logout() {
        user.isLoggedIn = false
        
        let budgets: [Budget] = Container.fetchItems()
        User.currentUser().budgets.forEach{ budget in
            DataHandlar.budgetHandlar.deleteItem(item: budget)
        }
        user.budgets = []
        let users: [User] = Container.fetchItems()
        for user in users {
            user.deleteFromSwiftData()
        }
        self.user = User()
//        let loggedInUser = self.user
//        self.user = users.first ?? User()
//        loggedInUser.deleteFromSwiftData()
//        FirestoreDBManager.shared.updateUser(user: user)
    }
    
    func signUp(userName: String, password: String) {
        self.user.configure(userName: userName, password: password)
        self.user.isLoggedIn = true
        self.user.addToSwiftData()
        self.user.addToFirebase()
    }
}

extension User {
    func login() {
        UserManager.shared.login(user: self)
    }
    
    func logout() {
        UserManager.shared.logout()
    }
    
    func signUp() {
        UserManager.shared.signUp(userName: self.userName, password: self.password)
    }
}
