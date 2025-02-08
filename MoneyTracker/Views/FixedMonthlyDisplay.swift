//
//  FixedMonthlyDisplay.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-07.
//

import SwiftUI

struct FixedMonthlyDisplay: View {
    @Environment(\.modelContext) private var modelContext
    @State private var addingElement = false
    @State private var total : Float = 0
    @State private var expenses : [Expense] = []
    let font = FontStyle()
    
    var body: some View {
        let model = InputModel(model: modelContext)
        
        VStack{
            Text("Fixed Monthly Payments")
                .font(Font.custom(font.fontStyle, size: 42))
                .multilineTextAlignment(.center)
            
            ListOfExpenses(expenses: expenses)
                .modelContainer(for: Expense.self)
            //----------------------Had to cast a binding for this to work ;-;----------------------//
            Spacer()
                .frame(height: 100)
            Total(total: $total)
            Spacer()
                .frame(height: 20)
            Button {
                withAnimation{
                    addingElement.toggle()
                }
                
            } label: {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 50))
            }

            Spacer()
                .frame(height: 20)
            NavBar()
        }
            .overlay{
                if (addingElement){
                    Color.black.opacity(0.15)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation{
                                addingElement.toggle()
                            }
                        }
                    VStack{
                        ExpenseInput()
                            .modelContainer(for: Expense.self)
                    }
                    .padding()
                    .background()
                    .cornerRadius(15)
                }
                
                
                
            }
            .onAppear(){
                expenses = model.filteredListings(category: .monthly)
                total = model.total(category: .monthly)
            }
            .onChange(of: addingElement){
                
                expenses = model.filteredListings(category: .monthly)
                total = model.total(category: .monthly)
                print(expenses)
            }
        
    }
}

#Preview {
    FixedMonthlyDisplay()
}
