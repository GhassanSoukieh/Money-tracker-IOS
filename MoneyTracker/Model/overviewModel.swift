//
//  overviewModel.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-18.
//

import Foundation


@Observable
class overviewModel {
    
    var TargtedBudgt = Budget()
    var budgetName: String
    var income: Double
    var currency : String
    var monthlyExpenses: Double
    var budgetDisplay: Int
    
    init(TargtedBudgt: Budget? = nil) {
        let safeBudget = TargtedBudgt ?? Budget() // Use a default Budget instance if nil
        self.TargtedBudgt = safeBudget
        self.budgetName = safeBudget.budgetname
        self.income = safeBudget.monthlyIncome
        self.monthlyExpenses = safeBudget.fixedMonthlyExpenses
        self.budgetDisplay = Int(safeBudget.monthlyIncome - safeBudget.fixedMonthlyExpenses)
        self.currency = safeBudget.currencyString
    }
    
    
    
    init () {
        self.budgetName = ""
        self.income = 0
        self.monthlyExpenses = 0
        self.budgetDisplay = 0
        self.currency = ""
    }
    
    
}
