//
//  ItemExpenseDisplay.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-06.
//

import SwiftUI

struct ItemExpenseDisplay: View {
    @State var expense: Expense
    let font = FontStyle()
    
    init (expense : Expense){
        self.expense = expense
    }
    
    var body: some View {
        HStack(){
            Text (expense)
                .font(Font.custom(font.fontStyle, size: 16))
            Spacer()
            
            Text(String(format: "%.0f", amount) + " $")
                .font(Font.custom(font.fontStyle, size: 16))
            Spacer()
            Text (date, style: .date)
                .font(Font.custom(font.fontStyle, size: 16))
            
            
            //Spacer()
                    
            
            
        }
        .padding(.vertical, 25)
        .padding(.horizontal, 20)
        .frame(width: UIScreen.main.bounds.width * 0.9, alignment: .leading)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
    }
}

#Preview {
    ItemExpenseDisplay(title: "Rent", category: .other, amount: 1200, date: Date())
}
