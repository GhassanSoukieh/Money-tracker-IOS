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
    private var model : ModelContext?
    var allItems: [T] = []
    private(set) var fliteredItems: [T] = []
    private(set) var total : Float = 0
    
    init (model : ModelContext){
        self.model = model
    }
    
    func fetchAllItems() {
        let descriptor = FetchDescriptor<T>()
        do {
            self.allItems = try model?.fetch(descriptor) ?? []
        }catch{
            print ("Couldn't fetch items: \(error)")
        }
    }
    
    func addItem(item: T) {
        print("I am being called")
        model?.insert(item)
        do{
            try model?.save()
            print("Added correctly")
        }catch{
            print("Error try to save while trying to add: ", item)
            print(error)
        }
        
        print (item)
        print ("added correctly")
    }
    
    func deleteItem(item: T) {
        print("Before delete: \(allItems.count)")
        model?.delete(item)
        print("Before delete: \(allItems.count)")
        try? model?.save()
    }
    
    func filteredListings<Value: Equatable>(
        keyPath: KeyPath<T, Value>,
        value: Value,
        listingSize: Int
    ) -> [T] {
        let filteredItems = allItems.filter { $0[keyPath: keyPath] == value || value as! String == "All"}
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
        return listingSize == 0 ? filteredItems : lastExpenses
    }
    
    func filterExpenseByDate(expenses: [Expense], startDate: Date, endDate: Date) -> [Expense]{
        return expenses.filter{startDate<$0.date && $0.date < endDate}
    }
    
    func filterExpenseByCategory(expenses: [Expense], category : Categories) -> [Expense]{
        return expenses.filter{$0.category == category || category == .all}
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




