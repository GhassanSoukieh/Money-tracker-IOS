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
    var userLoggedIn: Bool = false

    func authenticate() {
        if isSignUp {
            UserManager.shared.signUp(userName: self.username, password: self.password)
            self.userLoggedIn = true
        }else{
            let user = User(userName: self.username, password: self.password)
            
            FirestoreDBManager.shared.checkForUser(userName: user.userName, password: user.password){exists in
                if exists{
                    UserManager.shared.login(user: user)
                    UserManager.shared.user.isLoggedIn = true
                    self.userLoggedIn = true
                    
                    
                }else{
                    self.userNotFound = true
                }
            }
            
        }
    }
    
    func logout(){
        userLoggedIn.toggle()
        self.userLoggedIn = false
        UserManager.shared.logout()
    }
    
    func toggleAuthMode() {
        isSignUp.toggle()
    }
}
