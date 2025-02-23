//
//  overviewModel.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-18.
//

import Foundation


@Observable
class OverviewModel {
    
    var TargtedBudgt = Budget()
    var budgetName: String
    var income: Double
    var currency : String
    var monthlyExpenses: Double
    var budgetDisplay: Int
    var todayDate = Date()
    
    init(TargtedBudgt: Budget? = nil) {
        let safeBudget = TargtedBudgt ?? Budget() // Use a default Budget instance if nil
        self.TargtedBudgt = safeBudget
        self.budgetName = safeBudget.budgetName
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
    
    //Functions for the overView screen :
    
    func budgetCalculator(budget : Budget) -> Double {
        return (budget.monthlyIncome - getTotalMonthly(listOfExpenses: budget.expensesList))
    }
    
    func calculateProgression(originalBudget: Double, currentBudget: Double) -> Double {
        guard originalBudget > 0 else { return 0 }
        let progression = currentBudget / originalBudget
        return max(0, min(1, progression))
    }
    
    func getNonMonthy(listOfExpenses : [Expense]) -> ([Expense], Double) {
        var results : [Expense] = []
        var totalCost: Double = 0.0
        
        for expense in listOfExpenses {
            if expense.categoryRaw != Categories.monthly.rawValue {
                results.append(expense)
                totalCost += expense.amount
            }
        }
        return (results, totalCost)
    }
    
    func getTotalMonthly (listOfExpenses : [Expense]) -> Double {
        var results : Double = 0
        for expense in listOfExpenses {
            if expense.category.rawValue == Categories.monthly.rawValue {
                results += expense.amount
            }
        }
        return results
    }
    
    
    func getExpensesForCurrentMonth(expenses: [Expense], month: Date) -> [Expense] {
        let calendar = Calendar.current

        return expenses.filter { expense in
            let isSameMonth = calendar.isDate(expense.date, equalTo: month, toGranularity: .month)
            print("Expense Date: \(expense.date), Same Month: \(isSameMonth)")
            return isSameMonth
        }
    }

    

    
    
} //--------------------------------------- end of the class ----------------------------------------------------------------




