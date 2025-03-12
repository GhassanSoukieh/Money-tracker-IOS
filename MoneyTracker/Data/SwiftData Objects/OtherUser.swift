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

enum OtherUserKeys: String {
    case id
    case name
    case budgetId
    case invites
    case inviteId
    
    static func asKeys() -> [OtherUserKeys] {
        return [.id, .name, .budgetId, .invites, inviteId]
    }
}


func otherUserToFirestoreDictionary(_ otherUser: OtherUser) -> [String: Any] {
    var dictionary: [String: Any] = [
        OtherUserKeys.id.rawValue: otherUser.id.uuidString,
        OtherUserKeys.name.rawValue: otherUser.name
    ]
    
    
    if let budgetId = otherUser.budget?.id.uuidString {
        dictionary[OtherUserKeys.budgetId.rawValue] = budgetId
    }
    
    
    if !otherUser.invites.isEmpty {
        dictionary[OtherUserKeys.invites.rawValue] = otherUser.invites
    }
    
    return dictionary
}

func otherUserFromFirestoreDictionary(_ data: [String: Any]) -> OtherUser? {
    guard let idString = data[OtherUserKeys.id.rawValue] as? String,
          let id = UUID(uuidString: idString),
          let name = data[OtherUserKeys.name.rawValue] as? String else {
        return nil
    }
    
    let otherUser = OtherUser(name: name, id: id)
    
    
    if let invites = data[OtherUserKeys.invites.rawValue] as? [String] {
        otherUser.invites = invites
    }
    
    //Budget relationship would need to be set separately
    
    return otherUser
}
