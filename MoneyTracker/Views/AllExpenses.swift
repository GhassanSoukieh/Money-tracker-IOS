//
//  AllExpenses.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-20.
//

import SwiftUI
import SwiftData

struct AllExpenses: View {
    @State var listOfMonthlyExpenses : [Expense] = []
    

    var body: some View {
        Spacer()
            .frame(height: 30)
        HStack{
            
            Menu("Menu") {
                Text("Menu Item 1")
                Text("Menu Item 2")
                Text("Menu Item 3")
            }
            .padding(.horizontal, 40)
            .padding(.vertical, 5)
            .overlay(
                RoundedRectangle(cornerRadius: 70)
                    .stroke(Color.blue, lineWidth: 2)
            )
            Spacer()
                .frame(width: 100)
            Menu("Menu") {
                Text("Menu Item 1")
                Text("Menu Item 2")
                Text("Menu Item 3")
            }
            .padding(.horizontal, 40)
            .padding(.vertical, 5)
            //.border(Color.blue, width: 5)
            //.cornerRadius(5)
            .overlay(
                RoundedRectangle(cornerRadius: 70)
                    .stroke(Color.blue, lineWidth: 2)
            )
            
            
        }
        
        ListOfExpenses(expenses: CurrentBudget.currentBudget?.expensesOfBudget ?? [])
    }
}

#Preview {
    return AllExpenses()
}
