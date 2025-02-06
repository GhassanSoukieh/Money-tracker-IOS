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
    @State var amount = 0.0000
    @State var selectedDate = Date()
    @State var category = Categories.other
    @State var hehe = false
    
    
    
    var body: some View {
        
        InputField(title: "Name", value: $name)
        
        InputField(title: "Cost", value: $amount)
        
        
        HStack{
            Text ("Date")
                //.font(Font.custom("Abel", size: 20))
            DatePicker("" , selection : $selectedDate , displayedComponents: .date )
                //.font(Font.custom("Abel", size: 20))
                
        }
        .padding()
        .frame(width: UIScreen.main.bounds.width * 0.9)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
        
        HStack(){
            Text ("Catgory")
                .font(Font.custom("Abel", size: 20))
                .frame(maxWidth: .infinity, alignment: .leading)
            Picker("", selection: $category) {
                ForEach(Categories.allCases, id: \.self) { category in
                    Text(category.rawValue)
                        .font(Font.custom("Abel", size: 20))
                }
            }
            .frame (maxWidth: .infinity, alignment: .trailing)
        }
        .padding()
        .frame(width: UIScreen.main.bounds.width * 0.9)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
        //.font(Font.custom("Abel", size: 20))
        
        
        
        HStack {
            
            Button(action: {
                if (name.isEmpty || amount == 0.0000) {
                    hehe = true
                }else {
                    print ("Button is clicked ")
                    NewExpense.setName(name)
                    NewExpense.setAmount(amount)
                    NewExpense.setData(selectedDate)
                    NewExpense.setCatrgories(category)
                    
                    name = ""
                    amount = 0.0000
                    selectedDate = Date()
                    category = .other
                    
                    print ("NewItem Created")
                    print ("Name" , NewExpense.getName())
                    print ("Cost : " , NewExpense.getAmount())
                    print( "Date : " , NewExpense.getData())
                    print ("Catgory : " , NewExpense.getCatrgories())
                }
              
                
            }) {
                Text("Add")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    //.font(Font.custom("Abel", size: 20))
            }
        }
        .alert(isPresented: $hehe) {
                    Alert(title: Text("Missing information"), message: Text("Please make sure you fill all the information needed"), dismissButton: .default(Text("Got it")))
                }
    }
}


#Preview {
    ExpenseInput()
}
