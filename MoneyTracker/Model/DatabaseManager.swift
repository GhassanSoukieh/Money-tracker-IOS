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
    
    init (model : ModelContext){
        self.model = model
    }
    
    func update () {
        let descriptor = FetchDescriptor<T> ()
        let itemArray = try? model.fetch(descriptor)
        self.items = itemArray ?? []
    }
    
    func addItem(item: T) {
        model.insert(item)
        try? model.save()
        update()
        print ("added correctly")
    }
    
    func deleteItem(expense:Expense){
        model.delete(expense)
        try? model.save()
        update()
        
    }
    
    func deleteItem(item: T) {
        model.delete(item)
        try? model.save()
        update()
    }
    
    func filteredListings<Value: Equatable>(
        keyPath: KeyPath<T, Value>,
        value: Value
    ) -> [T] {
        let descriptor = FetchDescriptor<T>()
        do {
            let allItems = try model.fetch(descriptor)
            let filteredItems = allItems.filter { $0[keyPath: keyPath] == value }
            self.items = filteredItems
            return filteredItems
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
}



