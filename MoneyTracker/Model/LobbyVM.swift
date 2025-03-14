//
//  LobbyVM.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-06.
//

import Foundation

@Observable
class LobbyVM{
    var users: [OtherUser] = []
    
    init() {
        FirestoreDBManager.shared.fetchUsers {users in
            self.users = users
                .sorted{$0.name < $1.name}
                .filter{$0.name != UserManager.shared.user.userName}
            print("Users fetched successfully")
        }
             
    }
    
    func sendInvite(user: OtherUser){
        guard let budgetId = CurrentBudget.currentBudget?.id.uuidString
               else {
            print("Unable to get the id of the current budget")
            return
        }
        if let selectedUser = users.firstIndex(of: user){
            
            users[selectedUser].invites.append(budgetId)
            FirestoreDBManager.shared.inviteUser(user: users[selectedUser], budgetId: budgetId)
        }
    }
    
    func hasInvitations(user: OtherUser) -> Bool{
        return user.invites.contains(CurrentBudget.currentBudget?.id.uuidString ?? "")
    }
}
