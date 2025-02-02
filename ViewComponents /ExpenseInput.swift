//
//  ExpenseInput.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI



struct ExpenseInput: View {
    @State private var NewExpense = Expense(name: "", amount: 0)
    @State var name = ""
    @State var amount = ""
    
    
    var body: some View {
        Form {
            Section(header: Text("Enter Details")) {
                
                HStack{
                    Text ("Name")
                        .background(Color.gray.opacity(0.2))
                    TextField("", text: $name)
                }
                
                
                HStack{
                    Text ("Cost")
                    TextField("", text: $name)
                    
                }
                
                HStack{
                    Text ("Date")
                    TextField("", text: $name)
                }
                
                HStack{
                    Text ("Catgory")
                    TextField("", text: $name)
                    
                }
            }
            HStack {
                Button(action: {
                    let amountAsDouble: Double = Double(amount) ?? 0
                    NewExpense.setName(name)
                    NewExpense.setAmount(amountAsDouble)
                    print ("NewItem Created")
                    print ("Name" , NewExpense.getName())
                    print ("Cost : " , NewExpense.getAmount())
                }) {
                    Text("Add")
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                
                Spacer(minLength: 10) // Add space between the buttons
                
                Button(action: {
                    // Add action for "Done" button here
                }) {
                    Text("Done")
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
            
            
            
        }
        
    }
    
       
}


#Preview {
    ExpenseInput()
}
