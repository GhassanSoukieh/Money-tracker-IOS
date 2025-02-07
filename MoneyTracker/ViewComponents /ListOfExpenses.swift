//
//  ListOfExpenses.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-06.
//

import SwiftUI
import SwiftData

struct ListOfExpenses: View {
    @Query private var expenses: [Expense]
    
    var body: some View {
        
        List {
            ForEach(expenses) { expense in
                ItemExpenseDisplay(expense: expense)
                /*
                HStack {
                    VStack(alignment: .leading) {
                        Text(expense.name)
                            .font(.headline)
                        Text(expense.category.rawValue)
                            .font(.subheadline)
                    }
                }
                 */
            }
        }
    }
}

#Preview {
    ListOfExpenses()
}
