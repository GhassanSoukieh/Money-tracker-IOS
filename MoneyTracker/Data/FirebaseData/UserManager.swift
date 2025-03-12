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
    private init() {
        let fetchedUsers: [User] = Container.fetchItems()
        if let hasUser = fetchedUsers.first {
            self.user = hasUser
            if self.user.isLoggedIn {
                self.login(user: self.user)
            }
        }else{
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

            /*
            User.currentUser().budgets.forEach { budget in
                budget.user = newUser
                budget.addToFirebase()
            }
            */
            
            //let oldUser = UserManager.shared.user
            UserManager.shared.user = newUser
            //oldUser.deleteFromSwiftData()
            UserManager.shared.user.isLoggedIn = true
            newUser.addToSwiftData()
        }
        
    }
    
    
    func logout() {
        user.isLoggedIn = false
        
        let budgets: [Budget] = Container.fetchItems()
        budgets.forEach{budget in
            budget.deleteFromSwiftData()
        }
        user.budgets = []
        Container.insertItem(item: user)
        FirestoreDBManager.shared.updateUser(user: user)
         
        /*
        let users: [User] = Container.fetchItems()
        users.last?.deleteFromSwiftData()
         */
    }
    
    
    func signUp(userName: String, password: String) {
        self.user.configure(userName: userName, password: password)
        self.user.isLoggedIn = true
        self.user.addToSwiftData()
        self.user.addToFirebase()
    }
    
    
}



extension User {
    func login () {
        UserManager.shared.login(user: self)
    }
    
    func logout () {
        UserManager.shared.logout()
    }
    
    func signUp () {
        UserManager.shared.signUp(userName: self.userName, password: self.password)
    }
    
}
