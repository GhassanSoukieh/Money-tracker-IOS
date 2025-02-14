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
        do{
            try model.save()
        }
        catch {
            print ("error saving")
        }
    }
    
    func removeBudget (budget :Budget){
        model.delete(budget)
    }
    
    func countMonthlyTotal(expenses: [Expense]) -> Float {
        var total: Float = 0
        
        for expense in expenses.filter({ $0.category == .monthly }) {
            total += Float(expense.amount) // Important: Cast to Float if needed
        }
        
        print("totalIs", total)
        return total
    }
}
