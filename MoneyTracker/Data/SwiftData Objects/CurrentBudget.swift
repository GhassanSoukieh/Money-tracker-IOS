//
//  CurrentBudget.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-20.
//

import Foundation
import SwiftData
import SwiftUI

@Observable
class CurrentBudget{
    static var currentBudget : Budget?
    
    static func configure(budget: Budget){
        self.currentBudget = budget
    }
    
    static func getAllBudgets() -> [Budget] {
        return UserManager.shared.user.budgets
    }
    
    static func addBudget(budget: Budget) {
        if !UserManager.shared.user.budgets.contains(where: { $0.id == budget.id }) {
            UserManager.shared.user.budgets.append(budget)
        }
        
        budget.user = UserManager.shared.user
        
        if currentBudget == nil {
            currentBudget = budget
            configure(budget: budget)
        }
        
        UserManager.shared.refreshNeeded = true
    }
}
