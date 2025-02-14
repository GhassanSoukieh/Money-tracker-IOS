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
    
    var body: some View {
        
        List {
            ForEach(expenses) { expense in
                ItemExpenseDisplay(expense: expense)
                
            }
        }
        .listStyle(PlainListStyle())
        .onAppear{ print (expenses)}
    }
}

#Preview {
    let dummyExpenses: [Expense] = [
        Expense(name: "Lunch at Restaurant", amount: 45.00, category: .food),
        Expense(name: "Bus Ticket", amount: 3.50, category: .transport),
        Expense(name: "Movie Night", amount: 12.99, category: .entertainment),
        Expense(name: "New Jacket", amount: 80.00, category: .clothing),
        Expense(name: "Spotify Subscription", amount: 9.99, category: .monthly),
        Expense(name: "Groceries", amount: 120.75, category: .food),
        Expense(name: "Train Pass", amount: 50.00, category: .transport),
        Expense(name: "Concert Ticket", amount: 55.00, category: .entertainment),
        Expense(name: "Winter Coat", amount: 150.00, category: .clothing),
        Expense(name: "Phone Bill", amount: 40.00, category: .monthly),
        Expense(name: "Random Gift", amount: 25.00, category: .other)
    ]
    ListOfExpenses(expenses: dummyExpenses)
}
