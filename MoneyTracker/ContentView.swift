//
//  ContentView.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @State private var payment = Expense(name: "New Phone", amount: 12400)
    @Query private var expenses: [Expense]
    
    
    var body: some View {
        VStack {
            BudgetCreator()
            //FixedMonthlyDisplay()
            //OverView()
        }
        
    }
}

#Preview {
    ContentView()
}
