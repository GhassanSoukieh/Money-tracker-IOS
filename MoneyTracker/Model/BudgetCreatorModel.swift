//
//  BudgetCreatorModel.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-13.
//

import Foundation
import SwiftData



class BudgetCreatorModel {
    
    private var model : ModelContext
    
    init (model : ModelContext){
        self.model = model
    }
    
    func addBudget (budget :Budget){
        model.insert(budget)
    }
    
    func removeBudget (budget :Budget){
        model.delete(budget)
    }
    
    
}
