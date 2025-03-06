//
//  OtherUser.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-06.
//

import Foundation

class OtherUser: Identifiable {
    let id: UUID
    let name: String
    
    init(name: String, id: UUID) {
        self.name = name
        self.id = id
    }
}
