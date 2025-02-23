//
//  ContentView.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI
import SwiftData

let budgetNew = Budget()

struct ContentView: View {
    
    @State private var payment = Expense(name: "New Phone", amount: 12400)
    @Query private var expenses: [Expense]
    @Query private var budgets: [Budget]
    
    var body: some View {
        
        
        if let budget = budgets.first {
            OverView(budget: budget)
        }
        
     
    }
}

#Preview {
    ContentView()
}
