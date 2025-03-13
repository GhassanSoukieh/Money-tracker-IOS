//
//  Test.swift
//  MoneyTrackerTests
//
//  Created by Ghassan Soukieh on 2025-03-12.
//

import Testing
@testable import MoneyTracker

struct CurrencyConverterViewModelTest {
    
    @Test("Make sure the function converts the budget currency correctly")
    func convertBudgetCurrency() async throws {
        var model = await CurrencyConverterViewModel()
        var fetcher = CurrencyFetcher(ratingFrom: "testing")
        model.currencyFetcher = fetcher
        let originalBudget = CurrentBudget.currentBudget
        
        
        fetcher.currencyRates = [.Dollar: 2.0]
        let targetedCurrency = fetcher.currencyRates.first?.key.rawValue
        
        
        let budget1 = Budget(budgetName: "Personal Budget", monthlyIncome: 3500.00, currency: .Pound)
        budget1.expensesList = [
            Expense(name: "Expense 1", amount: 50, category: .food),
            Expense(name: "Expense 2", amount: 20, category: .entertainment),
            Expense(name: "Expense 3", amount: 100, category: .transport),
            Expense(name: "Expense 4", amount: 75, category: .clothing),
            Expense(name: "Expense 5", amount: 30, category: .monthly)
        ]
        
  
        CurrentBudget.currentBudget = budget1
        
   
        model.convertCurrency(to: targetedCurrency!)
        
   
        #expect(CurrentBudget.currentBudget?.expensesList.first?.amount == 100.0)
        #expect(CurrentBudget.currentBudget?.expensesList[1].amount == 40.0)
        #expect(CurrentBudget.currentBudget?.expensesList[2].amount == 200.0)
        #expect(CurrentBudget.currentBudget?.expensesList[3].amount == 150.0)
        #expect(CurrentBudget.currentBudget?.expensesList[4].amount == 60.0)
        

        #expect(CurrentBudget.currentBudget?.currencyString == "$")
        
      
        #expect(CurrentBudget.currentBudget?.monthlyIncome == 7000.0)
        #expect(CurrentBudget.currentBudget?.fixedMonthlyExpenses == (originalBudget?.fixedMonthlyExpenses ?? 0) * 2)
    }
    
}
