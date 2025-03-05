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
    
    static let shared = User(userName: "", password: "")
    
    
    var id = UUID()
    var userName: String
    var password: String
    var isLoggedIn: Bool = false
    @Relationship(deleteRule: .cascade)
    var Budgets: [Budget] = []
    
    
    private init(userName: String, password: String) {
        self.userName = userName
        self.password = ""
        self.password = hashPassword(password: password)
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
        Budgets = []
        id = UUID()
    }
}
