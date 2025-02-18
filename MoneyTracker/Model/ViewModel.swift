//
//  ViewModel.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-18.
//

import Foundation
import SwiftData

@Observable
class ViewModel {
    let model : ModelContext
    private var expenssesFromDatabase : DatabaseManager <Expense> {
        DatabaseManager <Expense> (model: model)
    }
    
    private var currentBudgetFromDatabase : DatabaseManager <SelectedBudget>{
        DatabaseManager <SelectedBudget> (model: model)
    }
    
    private var budgetsFromDatabase : DatabaseManager <Budget> {
        DatabaseManager <Budget> (model: model)
    }
    
    private(set) var currentBudget : Budget?
    private(set) var expenses : [Expense] = []
    
    
    init(model: ModelContext) {
        self.model = model
    }
    
    
    func setValues () {
        //currentBudget = currentBudgetFromDatabase
    }
}
