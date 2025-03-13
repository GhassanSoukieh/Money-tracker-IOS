//
//  AllExpenseModelTest.swift
//  MoneyTrackerTests
//
//  Created by Ghassan Soukieh on 2025-03-11.
//

import Testing
@testable import MoneyTracker


struct AllExpenseViewModelTest {
    
    @Test("Fetching expenses test")
    func fetchExpensesTest() async throws {
        let viewModel = AllExpenseViewModel()
        viewModel.timeFilter = .today
        viewModel.category = .all
        
        let orginalCurrentBudget = CurrentBudget.currentBudget
        
        let dummyExpenses = [
            Expense(name: "Dummy 1", amount: 50, category: .food),
            Expense(name: "Dummy 2", amount: 100, category: .entertainment),
            Expense(name: "Dummy 3", amount: 25, category: .food)
        ]
        
        CurrentBudget.currentBudget?.expensesList = dummyExpenses
        viewModel.fetchExpenses()
        
        
        
        
        #expect(viewModel.expenses.count == 3)
        #expect(viewModel.expenses.contains(where: { $0.name == "Dummy 1" }))
        #expect(viewModel.expenses.contains(where: { $0.name == "Dummy 2" }))
        #expect(viewModel.expenses.contains(where: { $0.name == "Dummy 3" }))
        
        CurrentBudget.currentBudget?.expensesList = orginalCurrentBudget!.expensesList
        
    }
    
    @Test("Testing Chart handlar")
    func testChartHandlar() async throws {
        
        let viewModel = AllExpenseViewModel()
        viewModel.expenses = [
            Expense(name: "Expense 1", amount: 50, category: .food),
            Expense(name: "Expense 2", amount: 50, category: .entertainment),
            Expense(name: "Expense 3", amount: 50, category: .entertainment),
            Expense(name: "Expense 3", amount: 50, category: .clothing)
        ]
        
        viewModel.chartHandlar()
        
        #expect(viewModel.chartInfo.count == 4)
        #expect(viewModel.chartInfo[1].propotion == 0.25)
        #expect(viewModel.chartInfo[2].propotion == 0.5)
        #expect(viewModel.chartInfo[3].propotion == 0.25)
        
    }
}// End of the testing.
