//
//  InputModel.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-06.
//

import Foundation
import SwiftData


@Observable
class DatabaseManager<T: PersistentModel> {
    private var model : ModelContext
    private(set) var items: [T] = []
    private(set) var total : Float = 0
    
    init (model : ModelContext){
        self.model = model
    }
    
    func addItem(item: T) {
        model.insert(item)
        try? model.save()
        print ("added correctly")
    }
    
    func deleteItem(item: T) {
        model.delete(item)
        try? model.save()
    }
    

    func filteredListings<Value: Equatable>(
        keyPath: KeyPath<T, Value>,
        value: Value,
        listingSize: Int
    ) -> [T] {
        let descriptor = FetchDescriptor<T>()
        do {
            let allItems = try model.fetch(descriptor)
            let filteredItems = allItems.filter { $0[keyPath: keyPath] == value }
            self.items = filteredItems
            if value is Expense{
                self.total = 0
            }
            filteredItems.forEach { expense in
                if let expense = expense as? Expense {
                    let amount = Float(expense.amount)
                    self.total += amount
                }
            }
            let lastExpenses = Array(filteredItems.suffix(listingSize))
            return listingSize == 0 ? filteredItems : lastExpenses
        } catch {
            print("Error fetching items: \(error)")
            return []
        }
    }
    
    func total<Value: Equatable>(
        keyPath: KeyPath<Expense, Value>,
        value: Value
    ) -> Float {
        var total: Float = 0
        let descriptor = FetchDescriptor<Expense>()
        
        do {
            let allItems = try model.fetch(descriptor)
            let filteredItems = allItems.filter { $0[keyPath: keyPath] == value }
            
            filteredItems.forEach { expense in
                let amount = Float(expense.amount)
                total += amount
            }
            
            return total
        } catch {
            print("Error fetching total: \(error)")
            return 0
        }
    }
        
        let filteredItems = allItems.filter { $0[keyPath: keyPath] == value }
        self.fliteredItems = filteredItems
        if value is Expense{
            self.total = 0
        }
        filteredItems.forEach { expense in
            if let expense = expense as? Expense {
                let amount = Float(expense.amount)
                self.total += amount
            }
        }
        let lastExpenses = Array(filteredItems.suffix(listingSize))
        self.fliteredItems = listingSize == 0 ? filteredItems : lastExpenses
        return listingSize == 0 ? filteredItems : lastExpenses
    }
    
    func filterExpenseByDate(expenses: [Expense], startDate: Date, endDate: Date) -> [Expense]{
        let filteredItems = expenses.filter{startDate<$0.date && $0.date < endDate}
        return filteredItems
    }
    /*
     func total<Value: Equatable>(
     keyPath: KeyPath<Expense, Value>,
     value: Value
     ) -> Float {
     var total: Float = 0
     let descriptor = FetchDescriptor<Expense>()
     
     do {
     let allItems = try model.fetch(descriptor)
     let filteredItems = allItems.filter { $0[keyPath: keyPath] == value }
     
     filteredItems.forEach { expense in
     let amount = Float(expense.amount)
     total += amount
     }
     
     return total
     } catch {
     print("Error fetching total: \(error)")
     return 0
     }
     }
     */

}



