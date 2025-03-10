//
//  OtherUser.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-06.
//

import Foundation
import SwiftData

@Model
final class OtherUser: Identifiable {
    
    @Attribute(.unique) var id: UUID
    var name: String
    
    @Relationship(inverse: \Budget.otherUsers)
    var budget: Budget?
    
    //Budget ID
    var invites: [String] = []
    init(name: String, id: UUID = UUID()) {
        self.name = name
        self.id = id
    }
}

