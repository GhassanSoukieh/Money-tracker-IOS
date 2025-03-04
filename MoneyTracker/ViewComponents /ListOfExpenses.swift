//
//  ListOfExpenses.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-06.
//

import SwiftUI
import SwiftData

struct ListOfExpenses: View {
    let expenses: [Expense]
    let budget : Budget
    
    var body: some View {
        
        List {
            ForEach(expenses) { expense in
                let zIndex: Double = expense.name == "Test" ? 1 : 0
                ItemExpenseDisplay(expense: expense , budget: budget)
                    .zIndex(zIndex)
                    .overlay {
                        if zIndex == 1 {
                            Text("HELO WORLD\nHELLO\nWORLD!")
                        }
                    }
                
            }
        }
        .listStyle(PlainListStyle())
        .onAppear{ print (expenses)}
    }
}

#Preview {
    let budget = Budget()
    budget.budgetName = "Winter Budget"
    budget.monthlyIncome = 5000
    budget.fixedMonthlyExpenses = 1500
    budget.currencyString = "SEK"

    let dummyExpenses: [Expense] = [
        Expense(name: "Lunch at Restaurant", amount: 45.00, category: .food),
        Expense(name: "Bus Ticket", amount: 3.50, category: .transport)
    ]
    
    return ListOfExpenses(expenses: dummyExpenses, budget: budget)
}

