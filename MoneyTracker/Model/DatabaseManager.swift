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
    private var currentBudget : SelectedBudget?
    
    init (model : ModelContext){
        self.model = model
    }
   
    //This will not work as the databaseManager is not always of type "SelectedBudget"
    func setCurrentBudget(budget: Budget? = nil){
        if budget != nil {
            self.currentBudget?.selectedBudget?.expensesOfBudget.removeAll()
            if let selectedBudget = budget as? T {
                addItem(item: selectedBudget)
            } else {
                print("Error: The budget is not of type \(T.self)")
            }
            
            let descriptor = FetchDescriptor<SelectedBudget>()
            self.currentBudget = try? model.fetch(descriptor).first
        }
    }
    
    
    func addItem(item: T) {
        model.insert(item)
        try? model.save()
        if let expenseItem = item as? Expense{
            self.currentBudget?.selectedBudget?.expensesOfBudget.append(expenseItem)
        }
        print ("added correctly")
    }
    
    func deleteItem(item: T) {
        model.delete(item)
        if let expenseItem = item as? Expense{
            if let index = self.currentBudget?.selectedBudget?.expensesOfBudget.firstIndex(of: expenseItem){
                self.currentBudget?.selectedBudget?.expensesOfBudget.remove(at: index)
            }else{
                print("Couldn't find element")
            }
        }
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



