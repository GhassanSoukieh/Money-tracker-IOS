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
final class User {
    var id: UUID
    var userName: String
    var password: String
    var isLoggedIn: Bool = false
    
    @Relationship(deleteRule: .cascade)
    var budgets: [Budget] = []
    
    var userFBToken: String?
    @Relationship(deleteRule: .cascade)
    var invites: [Invite] = []
    var handledInvites: Bool = false
    
    init(userName: String = "", password: String = "", id: UUID = UUID()) {
        self.id = id
        self.userName = userName
        self.password = ""
        self.password = password.isEmpty ? "" : hashPassword(password: password)
    }
    
    func configure(userName: String, password: String, id: UUID = UUID()) {
        self.userName = userName
        self.password = hashPassword(password: password)
        self.id = id
    }
    
    func hashPassword(password: String) -> String {
        let data = Data(password.utf8)
        let hash = SHA256.hash(data: data)
        return hash.compactMap { String(format: "%02x", $0) }.joined()
    }
    
    func verifyPassword(password: String) -> Bool {
        return hashPassword(password: password) == self.password
    }
    
    func reset() {
        userName = ""
        password = ""
    }
    
    
}

@Model
final class Invite {
    var id: UUID
    
    @Relationship(inverse: \User.invites)
    var inviteId: String

    
    init(id: UUID = UUID(), inviteId: String) {
        self.id = id
        self.inviteId = inviteId
    }
}


enum UserKeys: String {
    case id
    case userName
    case password
    case token = "userFBToken"
    case invites
    case inviteId
    case isLoggedIn
    case handledInvites
    
    static func asKeys() -> [UserKeys] {
        return [.id, .userName, .password, .token, .invites, .inviteId, .isLoggedIn, .handledInvites]
    }
}


extension User {
    func toFirestoreDictionary() -> [String: Any] {
        return [
            UserKeys.id.rawValue: id.uuidString,
            UserKeys.userName.rawValue: userName,
            UserKeys.password.rawValue: password,
            UserKeys.token.rawValue: userFBToken ?? "",
            UserKeys.invites.rawValue: invites.map { $0.id.uuidString },
            UserKeys.inviteId.rawValue: invites.map { $0.inviteId },
            UserKeys.isLoggedIn.rawValue: isLoggedIn,
            UserKeys.handledInvites.rawValue: handledInvites
        ]
    }
    
    static func fromFirestoreDictionary(_ data: [String: Any]) -> User? {
        guard let idString = data[UserKeys.id.rawValue] as? String,
              let id = UUID(uuidString: idString),
              let userName = data[UserKeys.userName.rawValue] as? String,
              let password = data[UserKeys.password.rawValue] as? String else {
            return nil
        }
        
        let user = User(userName: userName, password: "", id: id)
        user.password = password
        user.userFBToken = data[UserKeys.token.rawValue] as? String
        
        // Handle invites
        if let inviteIds = data[UserKeys.invites.rawValue] as? [String],
           let inviteStrings = data[UserKeys.inviteId.rawValue] as? [String],
           inviteIds.count == inviteStrings.count {
            for i in 0..<inviteIds.count {
                if let inviteUUID = UUID(uuidString: inviteIds[i]) {
                    let invite = Invite(id: inviteUUID, inviteId: inviteStrings[i])
                    user.invites.append(invite)
                }
            }
        }
        
        user.isLoggedIn = data[UserKeys.isLoggedIn.rawValue] as? Bool ?? false
        user.handledInvites = data[UserKeys.handledInvites.rawValue] as? Bool ?? false
        
        return user
    }
    
    static func currentUser() -> User {
        return UserManager.shared.user
    }
}

