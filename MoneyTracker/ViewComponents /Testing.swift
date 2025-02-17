//
//  Testing.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-17.
//

import SwiftUI
import SwiftData

struct Testing: View {
    
    @Environment(\.modelContext) private var modelContext
    @State var listOfMonthlyExpenses : [Expense] = []
    @Query private var expenses: [Expense]
  
    
    var body: some View {
        let model = DatabaseManager<Expense>(model : modelContext)
        Text ("Testing")
    }
}

#Preview {
    Testing()
}
