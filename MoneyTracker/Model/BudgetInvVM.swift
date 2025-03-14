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
    
    
    init() {
            loadBudgets()
        }
        
        func loadBudgets() {
            // Clear current budgets to avoid duplicates if this is called multiple times
            budgets = []
            
            UserManager.shared.user.invites.forEach { invite in
                FirestoreDBManager.shared.fetchBudget(budgetId: UUID(uuidString: invite.id.uuidString)!) { budget in
                    if budget == nil {
                        print("THERE IS NO SUCH BUDGET")
                        return
                    }
                    // Use the main thread for UI updates
                    DispatchQueue.main.async {
                        self.budgets.append(budget!)
                        print("Budget added successfully, count: \(self.budgets.count)")
                    }
                }
            }
        }
    
    func acceptInvite(budget: Budget) {
        budget.isShared = true
        
        let currentUser = OtherUser(name: User.currentUser().userName, id: User.currentUser().id)
        budget.otherUsers.append(currentUser)
        let index = budgets.firstIndex(of: budget)!
        budgets.remove(at: index)
        UserManager.shared.user.invites.remove(at: index)
        UserManager.shared.user.budgets.append(budget)
        budget.updateToFirebase()
        FirestoreDBManager.shared.updateUser(user: UserManager.shared.user)
        UserManager.shared.user.addToSwiftData()
        
    }
    
    func dismiss() {
        FirestoreDBManager.shared.updateInvites(user: UserManager.shared.user)
    }
}
