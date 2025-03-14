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
        // Clear existing chart data
        chartInfo.removeAll()
        
        // Track payment totals by user and total expense amount
        var userPayments: [String: Double] = [:]
        var totalExpenseAmount: Double = 0.0
        
        // Process all expenses in the current month
        for expense in listOfTheMonth {
            totalExpenseAmount += expense.amount
            
            if !expense.paidBy.isEmpty {
                // Add each payment to the user's total
                for payment in expense.paidBy {
                    userPayments[payment.name] = (userPayments[payment.name] ?? 0.0) + payment.amount
                }
            } else {
                // If no paidBy entries, assign to default user
                let defaultUser = "Owner"
                userPayments[defaultUser] = (userPayments[defaultUser] ?? 0.0) + expense.amount
            }
        }
        
        // Create a special "all" entry to track total
        chartInfo.append(ChartInfo(category: .all, count: Float(totalExpenseAmount), propotion: 1, rotation: 0, indexer: 0))
        
        // Get sorted users based on payment amounts
        let sortedUsers = userPayments.sorted { $0.value > $1.value }
        
        // Variables for tracking rotation
        var totalRotation: CGFloat = 0.0
        
        // Create chart info entries for each user
        for (index, (userName, paymentAmount)) in sortedUsers.enumerated() {
            // Calculate proportion based on payment amount
            let proportion = paymentAmount / totalExpenseAmount
            
            // Calculate rotation angle for this segment
            let segmentDegrees = proportion * 360.0
            let midpointDegrees = totalRotation + (segmentDegrees / 2.0)
            
            // Create chart info entry
            let info = ChartInfo(
                category: .other,
                count: Float(paymentAmount),
                propotion: Float(proportion),
                rotation: totalRotation,
                indexer: midpointDegrees
            )
            
            // Add to chart info array
            chartInfo.append(info)
            
            // Update total rotation for next segment
            totalRotation += CGFloat(segmentDegrees)
        }
        
        // Print debug information
        print("Total expense amount: \(totalExpenseAmount)")
        print("User payments: \(userPayments)")
        for (index, info) in chartInfo.enumerated().filter({ $0.0 > 0 }) {
            let userIndex = index - 1
            if userIndex < sortedUsers.count {
                let userName = sortedUsers[userIndex].key
                let amount = sortedUsers[userIndex].value
                print("User: \(userName), amount: \(amount), proportion: \(info.propotion), rotation: \(info.rotation)")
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
