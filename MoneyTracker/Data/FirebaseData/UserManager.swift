//
//  UserManager.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-10.
//

import Foundation



class UserManager {
    static let shared = UserManager()
    var user : User?
    private init() {}
    
    func setUser(){
        let fetchedUsers: [User] = Container.fetchItems()
        if let hasUser = fetchedUsers.first {
            self.user = hasUser
        }
        
    }
    
    func login(user: User) {
        
        let users: [User] = Container.fetchItems()
        for item in users {
            item.deleteFromSwiftData()
        }
        let updatedUser = user
        updatedUser.isLoggedIn = true
        Container.insertItem(item: user)
        self.user = updatedUser
    }
    
    
    func logout(user: User) {
        user.isLoggedIn = false
        Container.insertItem(item: user)
    }
    
    
}



extension User {
    func login () {
        UserManager.shared.login(user: self)
    }
    
    func logout () {
        UserManager.shared.logout(user: self)
    }
    
    
}
