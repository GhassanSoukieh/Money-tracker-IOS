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
    var id = UUID()
    var userName: String
    var password: String
    
    @Relationship(deleteRule: .cascade)
    var Budgets: [Budget] = []
    
    
    init(userName: String, password: String) {
        self.userName = userName
        self.password = ""
        self.password = hashPassword(password: password)
    }
    
    //https://tanaschita.com/swift-hash-functions/
    private func hashPassword(password: String) -> String {
        let data = Data(password.utf8)
        let hash = SHA256.hash(data: data)
        return hash.compactMap { String(format: "%02x", $0) }.joined()
    }
    //--------------------------------
    
    func verifyPassword(password: String) -> Bool {
        return hashPassword(password: password) == self.password
    }
}
