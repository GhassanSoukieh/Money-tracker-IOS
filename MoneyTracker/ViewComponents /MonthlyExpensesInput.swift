//
//  ExpenseInput.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI
import SwiftData



struct MonthlyExpensesInput: View {
    @Environment(\.modelContext) private var modelContext
    
    @State var name = ""
    @State var amount = 0.0000
    @State var category = Categories.monthly
    let font = FontStyle()
    @Query private var expenses: [Expense]
    
    
    
    
    var body: some View {
        let model = InputModel(model : modelContext)
        
        ScrollView{
            Text("Fixed Monthly")
                .font(Font.custom(font.fontStyle, size: 42))
            Text("Expenses")
                .font(Font.custom(font.fontStyle, size: 42))
            
            InputTemplate(title: "Name", value: $name)
            InputTemplate(title: "Cost", value: $amount)
            
            Text ("add")
                .padding(.horizontal , 30)
                .padding(.vertical , 10)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                .onTapGesture {
                    let newMonthlyExpense = Expense(
                        name : name,
                        amount: amount,
                        category: category
                    )
                    model.addExpense(expense: newMonthlyExpense)
                    name = ""
                    amount = 0
                }
            
            List {
                ForEach(expenses) { expense in
                    Text(expense.name)
                }
            }
            
        }
    }
}


#Preview {
    MonthlyExpensesInput()
    
    
}
