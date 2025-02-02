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
    @State var selectedDate = Date()
    @State var category = Categories.other
    
    var body: some View {
        
        
        HStack{
            Text ("Name")
                .font(Font.custom("Abel", size: 20))
            TextField("", text: $name)
                .multilineTextAlignment(.center)
                .font(Font.custom("Abel", size: 20))
        }
        .padding()
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
        
        HStack{
            Text ("Cost")
                .font(Font.custom("Abel", size: 20))
            TextField("", text: $amount)
                .multilineTextAlignment(.center)
                .font(Font.custom("Abel", size: 20))
        }
        .padding()
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
        
        HStack{
            Text ("Date")
                .font(Font.custom("Abel", size: 20))
            DatePicker("" , selection : $selectedDate , displayedComponents: .date )
                .font(Font.custom("Abel", size: 20))
        }
        .padding()
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
        
        HStack{
            Text ("Catgory")
                .font(Font.custom("Abel", size: 20))
            Picker("", selection: $category) {
                ForEach(Categories.allCases, id: \.self) { category in
                    Text(category.rawValue)
                        .font(Font.custom("Abel", size: 20))
                }
            }
        }
        .padding()
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
        .font(Font.custom("Abel", size: 20))
        
        
        
        HStack {
            
            Button(action: {
                print ("Button is clicked ")
                let amountAsDouble: Double = Double(amount) ?? 0
                NewExpense.setName(name)
                NewExpense.setAmount(amountAsDouble)
                NewExpense.setData(selectedDate)
                NewExpense.setCatrgories(category)
                
                name = ""
                amount = ""
                selectedDate = Date()
                category = .other
                
                print ("NewItem Created")
                print ("Name" , NewExpense.getName())
                print ("Cost : " , NewExpense.getAmount())
                print( "Date : " , NewExpense.getData())
                print ("Catgory : " , NewExpense.getCatrgories())
                
            }) {
                Text("Add")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .font(Font.custom("Abel", size: 20))
            }
        }
    }
}


#Preview {
    ExpenseInput()
}
