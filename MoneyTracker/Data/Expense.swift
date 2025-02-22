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
    @Attribute(.unique) var id: UUID = UUID()
    var name: String
    var amount: Double
    var date : Date = Date()
    var categoryRaw: String  // Store as String instead
    
    
    @Relationship(inverse: \Budget.expensesList)  // Establishes the inverse relationship
     var budget: Budget?
    

    var category: Categories {
        get { Categories(rawValue: categoryRaw) ?? .other }
        set { categoryRaw = newValue.rawValue }
    }
    
    init(name: String, amount: Double, category: Categories = .other) {
        self.name = name
        self.amount = amount
        self.categoryRaw = category.rawValue
    }
    
    func setBudget(budget : Budget){
        self.budget = budget
    }
    
   
}




enum Categories : String , CaseIterable, Codable {
    
    case food = "Food"
    case transport = "Transport"
    case entertainment = "Entertainment"
    case clothing = "Clothing"
    case other = "Other"
    case monthly = "Monthly"
    
}




