//  TestingView.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-17.
//

import SwiftUI
import SwiftData

struct TestingView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query private var budgets: [Budget]
    @Query private var expense: [Expense]
    
    
    
    var body: some View {
        let model = DatabaseManager<Budget>(model: modelContext)
        let model2 = DatabaseManager<Expense>(model: modelContext)
        
        VStack {
            Text("Add Budget")
                .onTapGesture {
                    
                    let newBudget = Budget(
                        budgetName: "hi", monthlyIncome: 4000, currency: .Dollar
                    )
                    
                    let newExpense = Expense(
                        name: "h1",
                        amount: 100,
                        category: .clothing
                    )
                    
                    let newExpense2 = Expense(
                        name: "h2",
                        amount: 100,
                        category: .clothing
                    )
                    
                    let newExpense3 = Expense(
                        name: "h3",
                        amount: 100,
                        category: .clothing
                    )
                    newExpense.setBudget(budget: newBudget)
                    newExpense2.setBudget(budget: newBudget)
                    newExpense3.setBudget(budget: newBudget)
                    
                    
                    
                    model.addItem(item: newBudget)
                }
        }
        VStack{
            Text("All exp")
            ForEach(expense) { expense in
                Text(expense.name)
            }
            
            VStack {
                ForEach(budgets) { budget in
                    Text(budget.budgetName)
                }
                
                Text("Delete all")
                    .onTapGesture {
                        for budget in budgets {
                            model.deleteItem(item: budget)
                        }
                        
                        for expense in expense {
                            model2.deleteItem(item: expense)
                        }
                    }
            }
            .onAppear {
                
                for budget in budgets {
                    print ("This is : \(budget.budgetName)")
                    for e in budget.expensesList {
                        print ("\(e.name)")
                    }
                }
            }
        }
    }
}
    

#Preview {
    TestingView()
}


