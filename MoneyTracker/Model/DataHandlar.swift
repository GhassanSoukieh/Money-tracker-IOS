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
    }
    
    static var expenseHandlar: DatabaseManager <Expense> = DatabaseManager(model: modelContext)
        
    static var budgetHandlar: DatabaseManager <Budget> = DatabaseManager(model: modelContext)
    
    func setCurrentBudget (){
        DataHandlar.budgetHandlar.fetchAllItems()
        CurrentBudget.configure(budget: DataHandlar.budgetHandlar.allItems.first ?? Budget())
        print("Debug: \(#file):\(#line) This is the current budget" ,CurrentBudget.currentBudget?.budgetName)
        
    }
    
   
}
