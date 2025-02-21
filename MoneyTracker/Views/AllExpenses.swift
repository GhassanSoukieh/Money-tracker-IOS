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
    @State var selectedItem = "All items"
    @State var selectedItem2 = "All items"
    
    
    var body: some View {
        Spacer()
            .frame(height: 30)
        HStack{
 
            Spacer()
            
            Menu() {
                Button("All items") {selectedItem = "All items"}
                Button("Filter 1") {selectedItem = "Filter 1"}
                Button("Filter 2") {selectedItem = "Filter 2"}
            } label: {
                Text(selectedItem)
                    .padding(.vertical, 4)
                    .padding(.horizontal, 36)
                    .background(RoundedRectangle(cornerRadius: 40)
                        .stroke(Color.blue.opacity(0.7), lineWidth: 1))
            }
            
            Spacer()
            
            Menu() {
                Button("All items") {selectedItem2 = "All items"}
                Button("Filter 1") {selectedItem2 = "Filter 1"}
                Button("Filter 2") {selectedItem2 = "Filter 2"}
            } label: {
                Text(selectedItem2)
                    .padding(.vertical, 4)
                    .padding(.horizontal, 36)
                    .background(RoundedRectangle(cornerRadius: 40)
                        .stroke(Color.blue.opacity(0.7), lineWidth: 1))
            }
            
            Spacer()            
        }
        
        ListOfExpenses(expenses: CurrentBudget.currentBudget?.expensesOfBudget ?? [])
    }
}

#Preview {
    return AllExpenses()
}
