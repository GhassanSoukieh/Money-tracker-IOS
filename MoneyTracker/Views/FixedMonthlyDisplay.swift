//
//  FixedMonthlyDisplay.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-07.
//

import SwiftUI
import SwiftData
struct FixedMonthlyDisplay: View {
    @Environment(\.modelContext) private var modelContext
    @State private var addingElement = false
    @State private var total : Float = 0
    @State private var expenses : [Expense] = []
    @Query private var expenses2 : [Expense]
    @State private var showExpenseInput : Bool = true
    let font = FontStyle()
    let budget = Budget()
    
    init () {
        //_model = State(initialValue: InputModel(model: modelContext))
    }
    var body: some View {
        let model = DatabaseManager<Expense>(model: modelContext)
        
        VStack{
            Text("Fixed Monthly Payments")
                .font(Font.custom(font.fontStyle, size: 42))
                .multilineTextAlignment(.center)
            
            ListOfExpenses(expenses: expenses , budget: budget)
                .frame(height: .infinity)
            //----------------------  Had to cast a binding for this to work ;-;  ----------------------//
            
            Total(total: $total)
            
            Button {
                withAnimation{
                    addingElement.toggle()
                }
                
            } label: {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 50))
            }
            NavBar(budget: budget)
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
                    ExpenseInput(budget : budget , addingElement: $showExpenseInput)
                        .modelContainer(for: Expense.self)
                }
                .padding()
                .background()
                .cornerRadius(15)
            }
            
            
            
        }
        .onAppear(){
            expenses = model.filteredListings(keyPath: \Expense.categoryRaw, value: Categories.monthly.rawValue, listingSize: 1)
            total = model.total
        }
        
        .onChange(of: expenses2){
            expenses = model.filteredListings(keyPath: \Expense.categoryRaw, value: Categories.monthly.rawValue, listingSize: 0)
            
            total = model.total
            print(expenses)
        }
    }
}

#Preview {
    FixedMonthlyDisplay()
}
