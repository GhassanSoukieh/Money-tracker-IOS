//
//  OverviewModelTest.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-03-13.
//


import Testing
@testable import MoneyTracker
import Foundation

struct OverviewModelTest {
    
    let model = OverviewModel()
    
    let testBudget: Budget = {
        let budget = Budget()
        budget.budgetName = "test"
        budget.monthlyIncome = 1500.0
        
        let expense1 = Expense(name: "Groceries", amount: 150.0, category: .food)
        let expense2 = Expense(name: "Movie Night", amount: 30.0, category: .entertainment)
        let expense3 = Expense(name: "Gym Membership", amount: 50.0, category: .food)
        let expense4 = Expense(name: "Rent", amount: 1200.0, category: .monthly)
        let expense5 = Expense(name: "Coffee", amount: 5.0, category: .other)
        let expense6 = Expense(name: "income", amount: -300, category: .income)

        budget.expensesList = [expense1, expense2, expense3, expense4, expense5, expense6]
        return budget
    }()
    
    
    
    
    @Test func testBudgetCalculator() async throws {
        #expect(model.budgetCalculator(budget: testBudget) == 300.0)
    }
    
    @Test func testGetNonMonthy() async throws {
        let (nonMonthlyExpenses, totalAmount) = model.getNonMonthy(listOfExpenses: testBudget.expensesList)

        #expect(nonMonthlyExpenses == [
            testBudget.expensesList[0],
            testBudget.expensesList[1],
            testBudget.expensesList[2],
            testBudget.expensesList[4],
            testBudget.expensesList[5]
        ])

        #expect(totalAmount == -65)
    }
    
    @Test("Test the budget display")
    func testBudgetDisplay() async throws {
        model.setBudgetToTheModel(budget: testBudget)
        #expect(model.BudgetDisplayMonthly == 600)
    }
    
    @Test("Testing for the function getExpensesForCurrentMonth")
    func testGetExpensesForCurrentMonth() async throws {
        let budget = Budget()
        let currentDate = Date()
        
        let expense1 = Expense(name: "Rent", amount: 100.0, category: .monthly)
        let expense2 = Expense(name: "Coffee", amount: 200.0, category: .other)
        let expense3 = Expense(name: "income", amount: 1300, category: .clothing)
        
        expense1.date = Calendar.current.date(byAdding: .month, value: -1, to: currentDate)!
        expense2.date = currentDate
        expense3.date = Calendar.current.date(byAdding: .month, value: 1, to: currentDate)!
        
        budget.expensesList = [expense1, expense2, expense3]
        
        let (results , sum) = model.getExpensesForCurrentMonth(expenses: budget.expensesList, month: currentDate)
        
        #expect(results == [expense2])
        #expect(sum == 200.0)

    }
    
    
    
    

    
    
    
    
    
    
    
    
    
    
    
} // end of overview testing
