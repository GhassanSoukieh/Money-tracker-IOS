//
//  ItemExpenseDisplay.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-06.
//

import SwiftUI

struct ItemExpenseDisplay: View {
    var budget : Budget
    @State var expense: Expense
    @Environment(\.modelContext) private var modelContext
    @State var addingElement = false
    let font = FontStyle()
    @State var isExpanded = false
    init (expense : Expense , budget : Budget){
        self.expense = expense
        self.budget = budget
    }
    
    var body: some View {
        let model = DatabaseManager<Expense>(model: modelContext)
        
        VStack{
            HStack {
                    Text(expense.name)
                        .font(Font.custom(font.fontStyle, size: 16))
                    Spacer()
                    
                    Text(String(format: "%.0f", abs(expense.amount)) + " " + budget.currencyString)
                        .font(Font.custom(font.fontStyle, size: 16))
                    Spacer()
                    Text(expense.date, style: .date)
                        .font(Font.custom(font.fontStyle, size: 16))
                }
                .contentShape(Rectangle())  // This ensures the entire HStack is tappable
                .onTapGesture {
                    withAnimation(.easeInOut) {
                        isExpanded.toggle()
                    }
                }
            /*
            if isExpanded {
                VStack{
                    ExpenseDetails(expense: $expense)
                }

            }
             */
        }
        .padding(.vertical, 25)
        .padding(.horizontal, 20)
        .frame(width: UIScreen.main.bounds.width * 0.9, alignment: .leading)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
        
        .swipeActions {
            Button{
                withAnimation{
                    model.deleteItem(item: expense)
                }
            }label: {
                Text ("Delete")
            }.tint(.red)
            Button{
                addingElement = true
            }label: {
                Text ("Edit")
            }
            .tint(.blue)
            
        }
        .sheet(isPresented: $addingElement){
            /*
             Color.black.opacity(0.15)
             .ignoresSafeArea()
             .onTapGesture {
             withAnimation{
             addingElement.toggle()
             }
             */
            VStack{
                ExpenseInput(addingElement: $addingElement, expense: expense)
                Spacer()
                    .frame(height: 100)
            }
            .padding()
            .background()
            .cornerRadius(15)
            
            
            
            
        }
        
        .sheet(isPresented: $isExpanded){
            ExpenseDetails(expense: $expense, isShowing: $isExpanded)
        }
        
    }
}

#Preview {
    let budget = Budget(budgetName: "Winter", monthlyIncome: 2000, currency: .Dollar)
    ItemExpenseDisplay(expense: Expense(name: "Coffee", amount: 5.0) , budget: budget)
}
