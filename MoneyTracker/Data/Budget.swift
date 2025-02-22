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
    var budgetname:String
    var monthlyIncome : Double
    var currencyString: String
    var fixedMonthlyExpenses: Double
    
    
 
    @Relationship(deleteRule: .cascade)
    var expensesList: [Expense] = []
    
    
    init(budgetname: String, monthlyIncome: Double, currency: Currency) {
        self.budgetname = budgetname
        self.monthlyIncome = monthlyIncome
        self.currencyString = currency.rawValue
        self.fixedMonthlyExpenses = 0
    }
    
    init() {
        self.budgetname = ""
        self.monthlyIncome = 0
        self.currencyString = ""
        self.fixedMonthlyExpenses = 0
        
    }
   
    func setMonthlyExpenses(_ fixedMonthlyExpenses: Double) {
        self.fixedMonthlyExpenses = fixedMonthlyExpenses
    }
}

enum Currency : String , CaseIterable, Codable {
    case Dollar = "$"
    case Euro = "€"
    case Pound = "£"
    case SwedishKrona = "kr"
}
