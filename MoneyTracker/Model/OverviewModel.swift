//
//  overviewModel.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-18.
//

import Foundation
import SwiftUI

@Observable
class OverviewModel {
    var noBudgets: Bool = true
    var navigatToBudgetCreation = false
    var targtedBudgt = Budget()
    var budgetName: String
    var currency : String
    var monthlyExpensesTotal: Double
    var budgetDisplay: Int
    var BudgetDisplayMonthly : Int
    var currentMonth = Date(){
        didSet{
            setBudgetToTheModel(budget: self.targtedBudgt)
        }
    }
    
    var listOfTheMonth : [Expense]
    var progression: Double = 0.0
    var currentMonthAsString: String {
        currentMonth.formatted(.dateTime.month())
    }
    var restOfBudget: Double {
        Double(budgetDisplay - Int(monthlyExpensesTotal))
    }
    
    var isShowingLobby = false
    init() {
        self.targtedBudgt = Budget()
        self.budgetName = ""
        self.currency = ""
        self.monthlyExpensesTotal = 0.0
        self.budgetDisplay = 0
        self.currentMonth = Date()
        self.listOfTheMonth = []
        self.progression = 0.0
        self.BudgetDisplayMonthly = 0
    }
    
    //Functions for the overView screen :
    
    
    func setBudgetToTheModel (budget : Budget) {
        self.targtedBudgt = budget
        self.budgetName = budget.budgetName
        self.currency = budget.currencyString
        (self.listOfTheMonth , self.monthlyExpensesTotal) = getExpensesForCurrentMonth(expenses: targtedBudgt.expensesList , month: currentMonth)
        budgetDisplay = Int(targtedBudgt.monthlyIncome - getTotalMonthly(listOfExpenses: targtedBudgt.expensesList))
        self.progression = calculateProgression(originalBudget: Double(budgetDisplay), currentBudget: restOfBudget)
        print ("BD" , budgetDisplay)
        print ("+" , Int(getIncomeForTheCurrentMonth(expenses: self.targtedBudgt.expensesList, month: self.currentMonth)))
        self.BudgetDisplayMonthly = budgetDisplay - Int(getIncomeForTheCurrentMonth(expenses: self.targtedBudgt.expensesList, month: self.currentMonth))
        
    }
    
    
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
            if expense.category.rawValue == Categories.monthly.rawValue /*|| expense.category.rawValue == Categories.income.rawValue*/ {
                results += expense.amount
            }
        }
        return results
    }
    

    func getExpensesForCurrentMonth(expenses: [Expense], month: Date) -> ([Expense], Double) {
        let calendar = Calendar.current
        
        var filteredExpenses = expenses.filter { expense in
            calendar.isDate(expense.date, equalTo: month, toGranularity: .month)
        }
        filteredExpenses = getNonMonthy(listOfExpenses: filteredExpenses).0
        let total = filteredExpenses.reduce(0) { $0 + $1.amount }
        
        return (filteredExpenses, total)
    }
    
    func changeToNextMonth(){
        self.currentMonth = Calendar.current.date(byAdding: .month, value: 1, to: self.currentMonth)!
    }
    
    func changeToPreviousMonth(){
        self.currentMonth = Calendar.current.date(byAdding: .month, value: -1, to: self.currentMonth)!
    }
    
    func changToCurrentMonth(){
        self.currentMonth = Date()
    }
    
    func getIncomeForTheCurrentMonth(expenses: [Expense], month: Date) -> Double {
        let calendar = Calendar.current

        let filteredExpenses = expenses.filter { expense in
            
            return calendar.isDate(expense.date, equalTo: month, toGranularity: .month) &&
                expense.category == .income
        }
        
        return filteredExpenses.reduce(0.0) { $0 + $1.amount }
        
    }

    
    
    
    
    
    
    
} //--------------------------------------- end of the class ----------------------------------------------------------------
