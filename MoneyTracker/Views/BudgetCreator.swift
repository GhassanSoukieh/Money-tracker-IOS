//
//  BudgetCreator.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-06.
//

import SwiftUI
import SwiftData





struct BudgetCreator: View {
    
    //Database setup: -----------------------------
    @Environment(\.modelContext) private var modelContext
    @Query private var budgets: [Budget]
    //---------------------------------------------
    //TextField components:
    var newBudget = Budget()
    @State private var budgetName: String = ""
    @State private var monthlyIncome: Double = 0
    @State private var currency : Currency = .Dollar
    @State var fixedMonthlyExpenses: Double = 0.0
    @State var totalMonthly : Float = 0.0000
    @State var youCanNavigate : Bool = false
    //
    
    
    
    
    
    
    //---------------------------------------------
    
    let font = FontStyle()
    
    var body: some View {
        
        
        let model = DatabaseManager<Budget>(model: modelContext)
        
        NavigationStack{
            VStack {
                Text("Budget")
                    .font(Font.custom(font.fontStyle, size: 42))
                Text("Creator")
                    .font(Font.custom(font.fontStyle, size: 42))
                
                InputTemplate(title: "Budget Name", value: $budgetName)
                InputTemplate(title: "Monthly Income", value: $monthlyIncome)
                
                
                Picker("Currency", selection: $currency) {
                    Text("Dollar").tag(Currency.Dollar)
                    Text("Euro").tag(Currency.Euro)
                    Text("Pound").tag(Currency.Pound)
                    Text("Swedish krona").tag(Currency.SwedishKrona)
                }
                .padding(1)
                .frame(width: UIScreen.main.bounds.width * 0.9)
                .background(Color.gray.opacity(0.2))
                .cornerRadius(20)
                
                
                NavigationLink(destination: MonthlyExpensesInput(budgetPassedFromBudgetCreator : newBudget)){
                    VStack {
                        Text("Set fixed monthly expenses")
                        
                        Text("Total \(Int(totalMonthly)) \(currency.rawValue)")
                            .foregroundColor(.black)
                        
                    }
                    .padding()
                    .frame(width: UIScreen.main.bounds.width * 0.9)
                    .background(Color.gray.opacity(0.2))   .cornerRadius(20)
                    
                }
            }
            
            Text("Create")
                .padding(.horizontal , 30)
                .padding(.vertical , 10)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                .onTapGesture {
                    newBudget.budgetname = budgetName
                    newBudget.monthlyIncome = monthlyIncome
                    newBudget.fixedMonthlyExpenses = Double(totalMonthly)
                    newBudget.currencyString = currency.rawValue
                    print ("test" , newBudget.fixedMonthlyExpenses)
                    print ("test" , newBudget.monthlyIncome)
                    model.addItem(item: newBudget)
                    print ("FinalTest")
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                        if let firstBudget = budgets.first {
                            print("First budget name: \(firstBudget.budgetname)")
                        } else {
                            print("No budgets found")
                        }
                        youCanNavigate = true
                    }
                }
            
                .navigationDestination(isPresented: $youCanNavigate) {
                    OverView()
                }
            
            Spacer()
        }.onAppear {
            totalMonthly = model.total(keyPath: \Expense.categoryRaw , value:Categories.monthly.rawValue)
        }
        .navigationBarBackButtonHidden(true)
    }
}


#Preview {
    
    BudgetCreator()
}
