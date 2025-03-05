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
    @Attribute(.unique) var id: UUID
    var budgetName:String
    var monthlyIncome : Double
    var currencyString: String
    var fixedMonthlyExpenses: Double
    
    
    
    
    @Relationship(deleteRule: .cascade)
    var expensesList: [Expense] = []
    
    @Relationship(inverse: \User.Budgets)
    var user: User?
    
    init(budgetName: String, monthlyIncome: Double, currency: Currency, id: UUID = UUID()) {
        self.budgetName = budgetName
        self.monthlyIncome = monthlyIncome
        self.currencyString = currency.rawValue
        self.fixedMonthlyExpenses = 0
        self.id = id
    }
    
    init() {
        self.budgetName = ""
        self.monthlyIncome = 0
        self.currencyString = ""
        self.fixedMonthlyExpenses = 0
        self.id = UUID()
    }
    
    func setMonthlyExpenses(fixedMonthlyExpenses: Double) {
        self.fixedMonthlyExpenses = fixedMonthlyExpenses
    }
    
    
}

