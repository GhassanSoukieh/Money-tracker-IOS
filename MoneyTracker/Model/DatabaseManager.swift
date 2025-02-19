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
    
    func budgetCalculator(budget : Budget) -> Double {
        print ("results",budget.monthlyIncome - budget.fixedMonthlyExpenses)
        return (budget.monthlyIncome - budget.fixedMonthlyExpenses)
    }
    
    func getNonMonthy(listOfExpenses : [Expense]) -> ([Expense], Double) {
        var results : [Expense] = []
        var totalCost: Double = 0.0
        
        for expense in listOfExpenses {
            if expense.categoryRaw != Categories.monthly.rawValue {
                results.append(expense)
                totalCost += expense.amount
            }
        }
        return (results, totalCost)
    }
    
    func calculateProgression(originalBudget: Double, currentBudget: Double) -> Double {
        guard originalBudget > 0 else { return 0 }
        
        let progression = currentBudget / originalBudget

        return max(0, min(1, progression)) // Clamp between 0 and 1
    }
}




