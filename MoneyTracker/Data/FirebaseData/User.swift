//
//  User.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-04.
//

import Foundation
import SwiftData
import CryptoKit


@Model
class User {
    
    static let shared = User()
    
    
    var id: UUID
    var userName: String
    var password: String
    var isLoggedIn: Bool = false
    @Relationship(deleteRule: .cascade)
    var Budgets: [Budget] = []
    var userFBToken: String?
    //Budget ID
    var invites: [String] = []
    var handledInvites: Bool = false
    private init() {
        
        let users: [User] = Container.fetchItems()
        if users.count > 0 {
            
            print("The user exists")
            self.isLoggedIn = users[0].isLoggedIn
            self.userName = users[0].userName
            self.password = users[0].password
            self.id = users[0].id
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                User.shared.addToFirebase()
            }
        }else{
            self.userName = ""
            self.password = ""
            self.id = UUID()
        }
        
        
    }
    
    
    func configure(userName: String, password: String) {
        self.userName = userName
        self.password = hashPassword(password: password)
        self.id = UUID()
    }
    
    //https://tanaschita.com/swift-hash-functions/
    func hashPassword(password: String) -> String {
        let data = Data(password.utf8)
        let hash = SHA256.hash(data: data)
        return hash.compactMap { String(format: "%02x", $0) }.joined()
    }
    //--------------------------------
    
    func verifyPassword(password: String) -> Bool {
        return hashPassword(password: password) == self.password
    }
    
    func reset() {
        userName = ""
        password = ""
        Budgets.removeAll()
        id = UUID()
        let budgets: [Budget] = Container.fetchItems()
        budgets.forEach{budget in
            budget.deleteFromSwiftData()
        }
        isLoggedIn = false
        
    }
}
