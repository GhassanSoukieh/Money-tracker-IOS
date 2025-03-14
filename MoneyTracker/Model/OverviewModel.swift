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
    var currency: String
    var monthlyExpensesTotal: Double
    var budgetDisplay: Int
    var BudgetDisplayMonthly: Int
    var isLoading = true
    var timer: Timer?
    var isSowiingSharedBudget: Bool
    
    var currentMonth = Date() {
        didSet {
            if !targtedBudgt.budgetName.isEmpty {
                setBudgetToTheModel(budget: self.targtedBudgt)
            }
        }
    }
    
    var listOfTheMonth: [Expense]
    var progression: Double = 0.0
    var currentMonthAsString: String {
        currentMonth.formatted(.dateTime.month())
    }
    var restOfBudget: Double {
        Double(budgetDisplay - Int(monthlyExpensesTotal))
    }
    
    var budgets: [Budget] = {
        return UserManager.shared.user.budgets
    }()
    
    var budgetIsShared = CurrentBudget.currentBudget?.isShared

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
        isSowiingSharedBudget = false
    }
    

    func startRefreshTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            
            if UserManager.shared.refreshNeeded {

                UserManager.shared.refreshNeeded = false
                

                self.refreshUI()
            }
        }
    }
    

    func stopRefreshTimer() {
        timer?.invalidate()
        timer = nil
    }
    

    func performInitialSetup() {
        self.budgets = UserManager.shared.user.budgets

        if CurrentBudget.currentBudget == nil && !UserManager.shared.user.budgets.isEmpty {
            CurrentBudget.currentBudget = UserManager.shared.user.budgets.first
            CurrentBudget.configure(budget: UserManager.shared.user.budgets.first!)
        }
        

        if let currentBudget = CurrentBudget.currentBudget {
            self.budgetIsShared = currentBudget.isShared
            self.isSowiingSharedBudget = budgetIsShared ?? false 
            self.setBudgetToTheModel(budget: currentBudget)
        }
        
        self.isLoading = false
    }
    

    func refreshUI() {

        if CurrentBudget.currentBudget == nil && !UserManager.shared.user.budgets.isEmpty {
            CurrentBudget.currentBudget = UserManager.shared.user.budgets.first
            CurrentBudget.configure(budget: UserManager.shared.user.budgets.first!)
        }

        self.budgets = UserManager.shared.user.budgets
        

        if let currentBudget = CurrentBudget.currentBudget {
            self.setBudgetToTheModel(budget: currentBudget)
        }
        

        self.isLoading = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.isLoading = false
        }
    }

    func handleExpensesChange() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if CurrentBudget.currentBudget != nil {
                self.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
            }
        }
    }

    func handleBudgetsChange() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if CurrentBudget.currentBudget != nil {
                self.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
            }
            if ((CurrentBudget.currentBudget?.isShared) != nil && (CurrentBudget.currentBudget?.isShared)!){
                self.budgetIsShared = true
            }
            self.budgets = UserManager.shared.user.budgets
        }
    }
    

    func selectBudget(budget: Budget) {
        withAnimation {
            CurrentBudget.configure(budget: budget)
            CurrentBudget.currentBudget = budget
            self.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
        }
    }
    

    
    func setBudgetToTheModel(budget: Budget) {
        guard !budget.budgetName.isEmpty else { return }
        
        self.targtedBudgt = budget
        self.budgetName = budget.budgetName
        self.currency = budget.currencyString
        
        do {
            (self.listOfTheMonth, self.monthlyExpensesTotal) = getExpensesForCurrentMonth(expenses: targtedBudgt.expensesList, month: currentMonth)
            
            let totalMonthly = getTotalMonthly(listOfExpenses: targtedBudgt.expensesList)
            budgetDisplay = Int(max(0, targtedBudgt.monthlyIncome - totalMonthly))
            
            let calculatedProgression = calculateProgression(originalBudget: Double(budgetDisplay), currentBudget: restOfBudget)
            self.progression = calculatedProgression
            
            let currentIncome = getIncomeForTheCurrentMonth(expenses: self.targtedBudgt.expensesList, month: self.currentMonth)
            self.BudgetDisplayMonthly = budgetDisplay - Int(currentIncome)
        } catch {
            print("Error setting budget to model: \(error)")
        }
    }
    
    func budgetCalculator(budget: Budget) -> Double {
        return (budget.monthlyIncome - getTotalMonthly(listOfExpenses: budget.expensesList))
    }
    
    func calculateProgression(originalBudget: Double, currentBudget: Double) -> Double {
        guard originalBudget > 0 else { return 0 }
        let progression = currentBudget / originalBudget
        return max(0, min(1, progression))
    }
    
    func getNonMonthy(listOfExpenses: [Expense]) -> ([Expense], Double) {
        var results: [Expense] = []
        var totalCost: Double = 0.0
        
        for expense in listOfExpenses {
            if expense.categoryRaw != Categories.monthly.rawValue {
                results.append(expense)
                totalCost += expense.amount
            }
        }
        return (results, totalCost)
    }
    
    func getTotalMonthly(listOfExpenses: [Expense]) -> Double {
        var results: Double = 0
        for expense in listOfExpenses {
            if expense.category.rawValue == Categories.monthly.rawValue {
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
    
    func changeToNextMonth() {
        self.currentMonth = Calendar.current.date(byAdding: .month, value: 1, to: self.currentMonth)!
    }
    
    func changeToPreviousMonth() {
        self.currentMonth = Calendar.current.date(byAdding: .month, value: -1, to: self.currentMonth)!
    }
    
    func changToCurrentMonth() {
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
