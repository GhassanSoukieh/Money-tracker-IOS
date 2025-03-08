//
//  BudgetCreatorViewModel.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-26.
//

import Foundation
import SwiftData
import SwiftUI

@Observable
class BudgetCreatorViewModel{
    var newBudget = Budget()
    var budgetName: String = ""
    var monthlyIncome: Double = 0
    var currency: Currency = .Dollar
    var fixedMonthlyExpenses: Double = 0.0
    var totalMonthly: Double = 0.0000
    var youCanNavigate: Bool = false
    var showError: Bool = false
    
    init (budget: Budget){

        self.budgetName = budget.budgetName
        self.monthlyIncome = budget.monthlyIncome
        self.fixedMonthlyExpenses = budget.fixedMonthlyExpenses
        self.newBudget = budget
    }
    
    
    init (){}
    
    
    func setBudget(){
        self.newBudget.budgetName = budgetName
        self.newBudget.monthlyIncome = monthlyIncome
        self.newBudget.currencyString = currency.rawValue
        self.newBudget.fixedMonthlyExpenses = fixedMonthlyExpenses
        self.newBudget.addToFirebase()
    }
    
    func calculateTotal(){
        self.totalMonthly = 0
        newBudget.expensesList.forEach{expense in
            self.totalMonthly += expense.amount
        }
    }
    
    
    
    
}


