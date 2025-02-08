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
    
    func editExpense(expense: Expense){
        deleteExpense(expense: expense)
        addExpense(expense: expense)
    }
    
    func total (category: Categories) -> Float{
        var total : Float = 0
        let categoryString = category.rawValue
        let predicate = #Predicate<Expense> {expense in
            expense.categoryRaw == categoryString
        }
        let descriptor = FetchDescriptor<Expense> (predicate: predicate)
        let expenseArray = try? model.fetch(descriptor)
        
        expenseArray?.forEach{expense in
            total += Float(expense.amount)
        }
        return total
    }
}
