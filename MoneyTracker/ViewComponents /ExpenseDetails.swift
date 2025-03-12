//
//  ExpenseDetails.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-12.
//

import SwiftUI

struct ExpenseDetails: View {
    @Binding var expense: Expense
    
    init(expense: Binding<Expense>) {
        _expense = expense
    }
    var body: some View {
        VStack{
            HStack{
                Text("Category:")
                Spacer()
                Text(expense.categoryRaw)
            }
            .padding()
            HStack{
                Text("Paid by:")
                Spacer()
                ForEach(expense.paidBy, id: \.self) { person in
                    VStack{
                        HStack{
                            Text(person.name)
                            Text(",")
                            Text(String(person.amount))
                        }
                    }

                    
                }
                
            }
            .padding()
            /*
            HStack{
                Text("Amount left: ")
                Spacer()
                Text("$100")
            }
            .padding()
             */
            VStack(alignment: .leading) {
                Text("Notes:")
                TextEditor(text: $expense.notes)
                    .frame(height: 100)
                    .cornerRadius(8)
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray, lineWidth: 1))
            }
            .padding()

        }
        
    }
}

#Preview {
    //ExpenseDetails()
}
