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
    @State var listOfMonthlyExpenses : [Expense] = []
    let font = FontStyle()
    @Query private var expenses: [Expense]
    
    
    
    
    var body: some View {
        let model = DatabaseManager<Expense>(model : modelContext)
            NavigationStack{
                VStack {
                    Text("Fixed Monthly")
                        .font(Font.custom(font.fontStyle, size: 42))
                    
                    Text("Expenses")
                        .font(Font.custom(font.fontStyle, size: 42))
                    
                    InputTemplate(title: "Name", value: $name)
                    InputTemplate(title: "Cost", value: $amount)
                    
                    
                    
                    HStack {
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
                                model.addItem(item: newMonthlyExpense)
                                name = ""
                                amount = 0
                            }
                        
                        
                        NavigationLink(destination: BudgetCreator()){
                            Text("Done")
                                .padding(.horizontal , 30)
                                .padding(.vertical , 10)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                    }
                }
                
            }
            .frame(height: 500)
        ScrollView {
            ListOfExpenses(expenses: listOfMonthlyExpenses)
                .frame(height: 600)
               
        }
        .onAppear{
            listOfMonthlyExpenses = model.filteredListings(keyPath: \.categoryRaw , value: Categories.monthly.rawValue, listingSize: 0)
           
            }
        
        .onChange(of: expenses) {
            listOfMonthlyExpenses = model.filteredListings(keyPath: \.categoryRaw , value: Categories.monthly.rawValue, listingSize: 0)
            }
         
        }
    }







#Preview {
    MonthlyExpensesInput()
    
    
}
