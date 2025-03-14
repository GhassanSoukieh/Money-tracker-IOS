//
//  UserManager.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-10.
//

import Foundation

class UserManager {
    static let shared = UserManager()
    var user: User
    
    
    var refreshNeeded = false
    
    private init() {
        let fetchedUsers: [User] = Container.fetchItems()
        if let hasUser = fetchedUsers.last {
            self.user = hasUser
            if self.user.isLoggedIn {
                print ("am going to log in")
                //self.login(user: self.user)
                
            }
        } else {
            let user = User()
            self.user = user
            user.addToSwiftData()
        }
        
        /*
        let budgets : [Budget] = Container.fetchItems()
        for budget in budgets {
            budget.user = self.user
        }
        */ 
        print(fetchedUsers.count)
        CurrentBudget.configure(budget: self.user.budgets.first ?? Budget())
    }
    
    func login(user: User) {
        print ("I got called baby ")
        FirestoreDBManager.shared.fetchUser(userName: user.userName, password: user.password) { fetchedUser in
            guard let newUser = fetchedUser else {
                print("Error: User not found or invalid credentials.")
                return
            }
            
            print ("new user is : ", newUser.userName , "Current user is : " , User.currentUser().userName)
            let offlineBudgets = self.user.budgets
            
            if (newUser.id != User.currentUser().id && !offlineBudgets.isEmpty) {
                
                print("Transferring \(offlineBudgets.count) offline budgets")
                
                for budget in offlineBudgets {
                    // Create a copy or ensure proper ownership transfer
                    budget.user = newUser
                    newUser.budgets.append(budget)
                    
                    // Add to Firebase
                    budget.addToFirebase()
                    
                    // Then remove from local storage
                    budget.deleteFromSwiftData()
                    print("Transferred budget: \(budget.budgetName ?? "unnamed")")
                }
            }
            
            print("check who is the new user ",newUser.userName)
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
            print ("Check this out " , UserManager.shared.user.isLoggedIn)
            print ("This is my test bab" , newUser.budgets.first?.budgetName)
        }
    }
    
    
    func logout() {
        
        let newUser = User()
        
        
        let currentBudgets = UserManager.shared.user.budgets
        
        
        if user.isLoggedIn {
            FirestoreDBManager.shared.updateUser(user: user)
        }
        

        user.isLoggedIn = false
        

        CurrentBudget.currentBudget = nil
        

        if !user.isLoggedIn {

            newUser.budgets = currentBudgets
            

            for budget in newUser.budgets {
                budget.user = newUser
            }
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
