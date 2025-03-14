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
        return User.currentUser().budgets
    }
    
    static func addBudget(budget: Budget) {
        if !User.currentUser().budgets.contains(where: { $0.id == budget.id }) {
            User.currentUser().budgets.append(budget)
        }
        
        budget.user = User.currentUser()
        
        if currentBudget == nil {
            currentBudget = budget
            configure(budget: budget)
        }
        
        UserManager.shared.refreshNeeded = true
    }
}
