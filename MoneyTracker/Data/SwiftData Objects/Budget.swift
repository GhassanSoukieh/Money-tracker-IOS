//
//  Budget.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-13.
//

import Foundation
import SwiftData

@Model

final class Budget : Identifiable {
    @Attribute(.unique) var id: UUID = UUID()
    var budgetName:String
    var monthlyIncome : Double
    var currencyString: String
    var fixedMonthlyExpenses: Double
    
    
    
    
    @Relationship(deleteRule: .cascade)
    var expensesList: [Expense] = []
    
    
    init(budgetName: String, monthlyIncome: Double, currency: Currency) {
        self.budgetName = budgetName
        self.monthlyIncome = monthlyIncome
        self.currencyString = currency.rawValue
        self.fixedMonthlyExpenses = 0
    }
    
    init() {
        self.budgetName = ""
        self.monthlyIncome = 0
        self.currencyString = ""
        self.fixedMonthlyExpenses = 0
        
    }
    
    func setMonthlyExpenses(fixedMonthlyExpenses: Double) {
        self.fixedMonthlyExpenses = fixedMonthlyExpenses
    }
}

enum Currency : String , CaseIterable, Codable {
    case Dollar = "$"
    case Euro = "€"
    case Pound = "£"
    case SwedishKrona = "kr"
    
    static func from(string: String) -> Currency? {
        return Currency.allCases.first { $0.rawValue == string }
    }
}
