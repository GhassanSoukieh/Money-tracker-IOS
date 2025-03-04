//
//  User.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-04.
//

import Foundation
import SwiftData

@Model
class User {
    var id = UUID()
    var userName: String
    var password: String
    
    init(userName: String, password: String) {
        self.userName = userName
        self.password = password
    }
}
