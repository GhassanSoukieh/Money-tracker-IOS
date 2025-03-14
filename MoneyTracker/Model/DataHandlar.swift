//
//  DataHandlar.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-21.
//

import Foundation
import SwiftData


class DataHandlar {
    
    static var modelContext: ModelContext!
    
    
    static func initialize(modelContext: ModelContext) {
       
        self.modelContext = modelContext
        print ("Data Handlar initialized")
    }
    
    static var expenseHandlar: DatabaseManager <Expense> = DatabaseManager(model: modelContext)
    
    static var budgetHandlar: DatabaseManager <Budget> = DatabaseManager(model: modelContext)
    
    static var userHandlar: DatabaseManager <User> = DatabaseManager(model: modelContext)
    
    func setCurrentBudget (){
        
        CurrentBudget.configure(budget: UserManager.shared.user.budgets.first!)
    }
}
