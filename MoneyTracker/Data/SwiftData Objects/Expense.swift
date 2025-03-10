//
//  Expense.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import Foundation
import SwiftData

@Model
final class Expense: Identifiable {
    @Attribute(.unique) var id: UUID
    var name: String
    var amount: Double
    var date: Date
    var categoryRaw: String  // Store as String instead
    
    
    
    @Relationship(inverse: \Budget.expensesList)  // Establishes the inverse relationship
    var budget: Budget?
    
    @Relationship(deleteRule: .cascade)
    var paidBy: [PaidBy] = []
    
    
    var category: Categories {
        get { Categories(rawValue: categoryRaw) ?? .other }
        set { categoryRaw = newValue.rawValue }
    }
    
    
    var notes: String?

    init(name: String, amount: Double, category: Categories = .other, id: UUID = UUID(), date: Date = Date()) {
        self.name = name
        self.amount = amount
        self.categoryRaw = category.rawValue
        self.id = id
        self.date = date
    }
    
    func setBudget(budget : Budget){
        self.budget = budget
    }
    
    
}



@Model
final class PaidBy {
    @Attribute(.unique) var id: UUID
    var name: String
    var amount: Double

    init(name: String, amount: Double, id: UUID = UUID()) {
        self.name = name
        self.amount = amount
        self.id = id
    }
}



