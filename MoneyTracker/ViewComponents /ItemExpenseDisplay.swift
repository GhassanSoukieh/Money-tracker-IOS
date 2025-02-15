//
//  ItemExpenseDisplay.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-06.
//

import SwiftUI

struct ItemExpenseDisplay: View {
    @State var expense: Expense
    @Environment(\.modelContext) private var modelContext
    let font = FontStyle()
    
    init (expense : Expense){
        self.expense = expense
    }
    
    var body: some View {
        let model = DatabaseManager<Expense>(model: modelContext)
        
        
        HStack{
            Text (expense.name)
                .font(Font.custom(font.fontStyle, size: 16))
            Spacer()
            
            Text(String(format: "%.0f", expense.amount) + " $")
                .font(Font.custom(font.fontStyle, size: 16))
            Spacer()
            Text (expense.date, style: .date)
                .font(Font.custom(font.fontStyle, size: 16))
        }
        
        
        .padding(.vertical, 25)
        .padding(.horizontal, 20)
        .frame(width: UIScreen.main.bounds.width * 0.9, alignment: .leading)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
        
        .swipeActions {
            Button{
                withAnimation{
                    model.deleteItem(expense: expense)
                }
                
                
                
            }label: {
                Text ("Delete")
            }.tint(.red)
            Button{
                //toDoItem.wrappedValue.isChanging.toggle()
                return
            }label: {
                Text ("Edit")
            }
            .tint(.blue)
            
        }
        
    }
}

#Preview {
    ItemExpenseDisplay(expense: Expense(name: "Coffee", amount: 5.0))
}
