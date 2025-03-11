//
//  BudgetInvVM.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-08.
//

import Foundation

@Observable
class BudgetInvVM: ObservableObject {
    var budgets: [Budget] = []
    
    
    init(){
        User.currentUser().invites.forEach { invite in
            FirestoreDBManager.shared.fetchBudget(budgetId: UUID(uuidString: invite.inviteId)!){ budget in
                if budget == nil {
                    print("THERE IS NO SUCH BUDGET")
                    return
                }
                self.budgets.append(budget!)
            }
        }
    }
    
    func acceptInvite(budget: Budget) {
        budget.isShared = true
        
        let currentUser = OtherUser(name: User.currentUser().userName, id: User.currentUser().id)
        budget.otherUsers.append(currentUser)
        let index = budgets.firstIndex(of: budget)!
        budgets.remove(at: index)
        User.currentUser().invites.remove(at: index)
        budget.updateToFirebase()
        
    }
    
    func dismiss() {
        FirestoreDBManager.shared.updateInvites(user: User.currentUser())
    }
}
