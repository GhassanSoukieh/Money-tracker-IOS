//
//  ContentView.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @Query private var expenses: [Expense]
    let dataHandlar = DataHandlar()
    var body: some View {
        VStack {
            //BudgetCreator()
            AllExpenses()
        }
        .onAppear{
            DataHandlar.initialize(modelContext: modelContext)
            dataHandlar.setCurrentBudget()
        }
    }
}

#Preview {
    ContentView()
}
