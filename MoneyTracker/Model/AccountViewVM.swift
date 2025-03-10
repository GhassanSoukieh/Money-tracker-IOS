//
//  AccountViewVM.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-05.
//

import Foundation


@Observable
class AccountViewVM {
    var username: String = ""
    var password: String = ""
    var isSignUp: Bool = false
    var inputIsEmpty = false
    var userNotFound: Bool = false
    var userLoggedIn: Bool = User.shared.isLoggedIn{
        didSet{
            User.shared.isLoggedIn = userLoggedIn
            User.shared.deleteFromSwiftData()
            if userLoggedIn == false{
                User.shared.reset()
            }
            User.shared.addToSwiftData()
        }
    }

    func authenticate() {
        if isSignUp {
            User.shared.configure(userName: self.username, password: self.password)
            User.shared.addToFirebase()
            let budgets: [Budget] = Container.fetchItems()
            budgets.forEach {budget in
                budget.user = User.shared
                budget.addToFirebase()
            }
            userLoggedIn.toggle()
        }else{
            FirestoreDBManager.shared.checkForUser(userName: self.username, password: User.shared.hashPassword(password: self.password)){exists in
                if exists{
                    FirestoreDBManager.shared.fetchUser(userName: self.username, password: self.password){_ in 
                        let budgets: [Budget] = Container.fetchItems()
                        budgets.forEach {budget in
                            budget.user = User.shared
                            budget.addToFirebase()
                        }
                        self.userLoggedIn.toggle()
                    } 
                }else{
                    self.userNotFound = true
                }
            }
            
        }
    }
    
    func toggleAuthMode() {
        isSignUp.toggle()
    }
}
