//
//  LobbyVM.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-06.
//

import Foundation


class LobbyVM{
    var users: [OtherUser] = []
    
    init() {
        FirestoreDBManager.shared.fetchUsers {users in
            self.users = users
                .sorted{$0.name < $1.name}
                .filter{$0.name != User.shared.userName}
        }
    }
}
