//
//  SharedBudgetVM.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-13.
//

import Foundation
import SwiftUI



@Observable
class SharedBudgetVM {
    var navigateToBudgetCreation = false
    var targetedBudget = Budget()
    var budgetName: String = ""
    var currency: String = ""
    var monthlyExpensesTotal: Double = 0.0
    var budgetDisplay: Int = 0
    var isLoading = true
    var isShowingLobby = false
    
    var currentMonth = Date() {
        didSet {
            if !targetedBudget.budgetName.isEmpty {
                setBudgetToTheModel(budget: self.targetedBudget)
            }
        }
    }
    
    var listOfTheMonth: [Expense] = []
    var chartInfo: [ChartInfo] = []
    
    var currentMonthAsString: String {
        currentMonth.formatted(.dateTime.month())
    }
    
    var restOfBudget: Double {
        Double(budgetDisplay - Int(monthlyExpensesTotal))
    }
    
    var budgets: [Budget] {
        return User.currentUser().budgets
    }
    
    init() {
        performInitialSetup()
    }
    
    func performInitialSetup() {
        if CurrentBudget.currentBudget == nil && !User.currentUser().budgets.isEmpty {
            CurrentBudget.currentBudget = User.currentUser().budgets.first
            CurrentBudget.configure(budget: User.currentUser().budgets.first!)
        }
        
        if let currentBudget = CurrentBudget.currentBudget {
            self.setBudgetToTheModel(budget: currentBudget)
        }
        
        self.isLoading = false
        chartHandler()
    }
    
    func refreshUI() {
        if CurrentBudget.currentBudget == nil && !User.currentUser().budgets.isEmpty {
            CurrentBudget.currentBudget = User.currentUser().budgets.first
            CurrentBudget.configure(budget: User.currentUser().budgets.first!)
        }
        
        if let currentBudget = CurrentBudget.currentBudget {
            self.setBudgetToTheModel(budget: currentBudget)
        }
        
        chartHandler()
        
        self.isLoading = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.isLoading = false
        }
        
        if UserManager.shared.refreshNeeded {
            UserManager.shared.refreshNeeded = false
        }
    }
    
    func selectBudget(budget: Budget) {
        withAnimation {
            CurrentBudget.configure(budget: budget)
            CurrentBudget.currentBudget = budget
            self.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
            chartHandler()
        }
    }
    
    func setBudgetToTheModel(budget: Budget) {
        guard !budget.budgetName.isEmpty else { return }
        
        self.targetedBudget = budget
        self.budgetName = budget.budgetName
        self.currency = budget.currencyString
        
        (self.listOfTheMonth, self.monthlyExpensesTotal) = getExpensesForCurrentMonth(expenses: targetedBudget.expensesList, month: currentMonth)
        
        let totalMonthly = getTotalMonthly(listOfExpenses: targetedBudget.expensesList)
        budgetDisplay = Int(max(0, targetedBudget.monthlyIncome - totalMonthly))
    }
    
    func chartHandler() {
        chartInfo.removeAll()
        chartInfo.append(ChartInfo(category: .all, count: 0, propotion: 1, rotation: 0, indexer: 0))
        
        listOfTheMonth.enumerated().forEach { (index, expense) in
            chartInfo[0].count += 1
            if let index = chartInfo.firstIndex(where: {$0.category == expense.category}) {
                chartInfo[index].count += 1
            } else {
                chartInfo.append(ChartInfo(category: expense.category, count: 1, propotion: 1 / chartInfo[0].count, rotation: 0, indexer: 0))
            }
        }
        
        var totalRotation: Float = 0
        chartInfo.enumerated().forEach { (index, category) in
            chartInfo[index].propotion = chartInfo[index].count / chartInfo[0].count
            print(chartInfo[index].propotion)
            
            switch index {
            case 0:
                return
            case 1:
                chartInfo[index].rotation = 0
                chartInfo[index].indexer = CGFloat((chartInfo[index].propotion * 360) / 2)
                totalRotation = Float(chartInfo[index].propotion * 360)
            default:
                chartInfo[index].rotation = CGFloat(totalRotation)
                print(chartInfo[index].rotation)
                let previousRotation = chartInfo[index].rotation
                let nextRotation = chartInfo[index].propotion * 360
                totalRotation += Float(nextRotation)
                chartInfo[index].indexer = CGFloat((CGFloat(nextRotation)/2) + previousRotation)
            }
        }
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
    
    func getTotalMonthly(listOfExpenses: [Expense]) -> Double {
        return listOfExpenses.filter { $0.category.rawValue == Categories.monthly.rawValue }
            .reduce(0) { $0 + $1.amount }
    }
    
    func getNonMonthy(listOfExpenses: [Expense]) -> ([Expense], Double) {
        let filteredExpenses = listOfExpenses.filter { $0.categoryRaw != Categories.monthly.rawValue }
        let totalCost = filteredExpenses.reduce(0) { $0 + $1.amount }
        return (filteredExpenses, totalCost)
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
    
    func getIncomeForTheCurrentMonth(expenses: [Expense], month: Date) -> Double {
        let calendar = Calendar.current
        
        let filteredExpenses = expenses.filter { expense in
            return calendar.isDate(expense.date, equalTo: month, toGranularity: .month) &&
                expense.category == .income
        }
        
        return filteredExpenses.reduce(0.0) { $0 + $1.amount }
    }
}
