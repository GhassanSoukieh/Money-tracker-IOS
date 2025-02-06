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
    let font = FontStyle()
    
    
    
    var body: some View {
        
        InputExpense(title: "Name", value: $name)
        
        InputExpense(title: "Cost", value: $amount)
        
        
        HStack{
            Text ("Date")
                .font(Font.custom(font.fontStyle, size: 18))
            DatePicker("" , selection : $selectedDate , displayedComponents: .date )
                .font(Font.custom(font.fontStyle, size: 18))
                
        }
        .padding()
        .frame(width: UIScreen.main.bounds.width * 0.9)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
        
        HStack(){
            Text ("Catgory")
                .font(Font.custom(font.fontStyle, size: 18))
                .frame(maxWidth: .infinity, alignment: .leading)
            Picker("", selection: $category) {
                ForEach(Categories.allCases, id: \.self) { category in
                    Text(category.rawValue)
                        .font(Font.custom(font.fontStyle, size: 18))
                }
            }
            .frame (maxWidth: .infinity, alignment: .trailing)
        }
        .padding()
        .frame(width: UIScreen.main.bounds.width * 0.9)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
        .font(Font.custom(font.fontStyle, size: 18))
        
        
        Spacer()
            .frame(maxHeight: 60)
        HStack  {
            
            Button(action: {
                if (name.isEmpty || amount == 0.0000) {
                    hehe = true
                }else {
                    print ("Button is clicked ")
                    NewExpense.name = name
                    NewExpense.amount = amount
                    NewExpense.date = selectedDate
                    //NewExpense.catrgories = category
                    
                    name = ""
                    amount = 0.0000
                    selectedDate = Date()
                    category = .other
                 
                }
              
                
            }) {
                Text("Add")
                    .padding(.horizontal , 30)
                    .padding(.vertical , 10)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    //.font(Font.custom("Abel", size: 20))
            }
            Spacer()
                .frame(width: 160)
            Button {
                
            } label: {
                Text("Done")
                    .padding(.horizontal , 30)
                    .padding(.vertical , 10)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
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
