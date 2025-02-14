//
//  InputModel.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-06.
//

import Foundation
import SwiftData


@Observable
class InputModel {
    private var model : ModelContext
    private(set) var expenses : [Expense] = []
    init (model : ModelContext){
        self.model = model
    }
    
    func update () {
        let descriptor = FetchDescriptor<Expense> ()
        let expenseArray = try? model.fetch(descriptor)
        
        self.expenses = expenseArray ?? []
        print(self.expenses)
    }
    func addExpense(expense:Expense) {
        model.insert(expense)
        try? model.save()
        update()
        print ("added correctly")
    }
    
    func deleteExpense(expense:Expense){        
        model.delete(expense)
        try? model.save()
        update()
        
    }
    
    func editExpense(expense: Expense){
        deleteExpense(expense: expense)
        addExpense(expense: expense)
    }
    
    func filteredListings (category: Categories) -> [Expense] {
        let categoryString = category.rawValue
        print(categoryString)
        let predicate = #Predicate<Expense> {expense in
            
            expense.categoryRaw == categoryString
        }
        let sortDescriptor = SortDescriptor<Expense>(\.date, order: .forward)
        let descriptor = FetchDescriptor<Expense> (predicate: predicate, sortBy: [sortDescriptor])
        do {
            self.expenses = try model.fetch(descriptor)
            return try model.fetch(descriptor)
        }catch{
            print ("Error fetching expenses: \(error)")
            return []
        }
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
        
            let amount = Float(expense.amount)
            print (amount)
            total += amount
        }
        print (total)
        return total
    }
}


