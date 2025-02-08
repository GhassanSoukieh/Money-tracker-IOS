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
    
    var category: Categories {
        get { Categories(rawValue: categoryRaw) ?? .other }
        set { categoryRaw = newValue.rawValue }
    }
    
    init(name: String, amount: Double, category: Categories = .other) {
        self.name = name
        self.amount = amount
        self.categoryRaw = category.rawValue
    }
}




enum Categories : String , CaseIterable , Identifiable {
    
    case food = "Food"
    case transport = "Transport"
    case entertainment = "Entertainment"
    case clothing = "Clothing"
    case other = "Other"
    var id: String { self.rawValue }
}


func categoriesAreEqual (cat1: Categories, cat2: Categories) -> Bool {
    return cat1 == cat2
}


