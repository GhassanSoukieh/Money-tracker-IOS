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
        if (budgetName.isEmpty || monthlyIncome.isZero){
            showError = true
        }
        else {
            self.newBudget.budgetName = budgetName
            self.newBudget.monthlyIncome = monthlyIncome
            self.newBudget.currencyString = currency.rawValue
            self.newBudget.fixedMonthlyExpenses = fixedMonthlyExpenses
            if User.currentUser().isLoggedIn {
                self.newBudget.addToFirebase()
            }
            for expense in newBudget.expensesList {
                expense.setBudget(budget: newBudget)
                DataHandlar.expenseHandlar.addItem(item: expense)
            }
            
            DataHandlar.budgetHandlar.addItem(item: newBudget)
            CurrentBudget.currentBudget = newBudget
            if(User.currentUser().budgets.contains(CurrentBudget.currentBudget!)){
                User.currentUser().budgets.append(CurrentBudget.currentBudget!)
            }
            print ("Before navigation" , CurrentBudget.currentBudget!.budgetName)
            youCanNavigate.toggle()
        }
    }
    
    func calculateTotal(){
        self.totalMonthly = 0
        newBudget.expensesList.forEach{expense in
            self.totalMonthly += expense.amount
        }
    }
    
    
    
    
}


