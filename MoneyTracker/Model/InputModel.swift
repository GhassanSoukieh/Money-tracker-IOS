//
//  InputModel.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-06.
//

import Foundation
import SwiftData



class InputModel  {
    private var model : ModelContext
    
    init (model : ModelContext){
        self.model = model
    }
    
    
    func addExpense(expense:Expense) {
        model.insert(expense)
    }
    
    func deleteExpense(expense:Expense){        
        model.delete(expense)
    }
}
