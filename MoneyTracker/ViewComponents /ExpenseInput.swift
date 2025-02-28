//
//  ExpenseInput.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI
import SwiftData



struct ExpenseInput: View {
    
    
    
    
    @Binding var addingElement: Bool
    @Environment(\.modelContext) private var modelContext
    
    @State var name = ""
    @State var amount = 0.0000
    @State var selectedDate = Date()
    @State var category = Categories.other
    @State var validation = false
    let font = FontStyle()
    @Query private var expenses: [Expense]
    @State var isPresented: Bool = true
    
    
    
    
    var body: some View {
        
        if (addingElement){
            
            let model = DatabaseManager<Expense>(model: modelContext)
            InputTemplate(title: "Name", value: $name)
            
            InputTemplate(title: "Cost", value: $amount)
            
            
            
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
                    if (name.isEmpty || amount <= 1) {
                        validation = true
                    }else {
                        
                        let newExpense = Expense(name: name, amount: amount, category: category)
                        print(newExpense.category.rawValue)
                        newExpense.date = selectedDate
                        print ("Lets add to" , CurrentBudget.currentBudget!)
                        newExpense.setBudget(budget: CurrentBudget.currentBudget!)
                        model.addItem(item: newExpense)
                        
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
                        .onTapGesture {
                            addingElement = false
                        }
                }
                
                
            }
            .alert(isPresented: $validation) {
                Alert(title: Text("Missing information"), message: Text("Please make sure you fill all the information needed"),
                      dismissButton: .default(Text("Got it")))
            }
            
            /*
             ForEach(expenses) { expense in
             ItemExpenseDisplay(expense: expense)
             }
             */
            
            
        }
    }
    
}


#Preview {
    // ExpenseInput()
    
    
}
