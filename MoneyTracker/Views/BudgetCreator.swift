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
    @Query private var expenses: [Expense]
    //---------------------------------------------
    //TextField components:
    @State var newBudget = Budget()
    @State private var budgetName: String = ""
    @State private var monthlyIncome: Double = 0
    @State private var currency : Currency = .Dollar
    @State var fixedMonthlyExpenses: Double = 0.0
    @State var totalMonthly : Double = 0.0000
    @State var youCanNavigate : Bool = false
    @State var showError : Bool = false
    
    
    
    
    
    
    
    //---------------------------------------------
    
    let font = FontStyle()
    
    var body: some View {
        
        
        let model = DatabaseManager<Budget>(model: modelContext)
        let budgetModel = OverviewModel()
        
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
                
                
                NavigationLink(destination: MonthlyExpensesInput(newBudget: $newBudget)){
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
                    if (budgetName.isEmpty || monthlyIncome.isZero){
                        showError = true
                    }
                    else {
                        newBudget.budgetName = budgetName
                        newBudget.monthlyIncome = monthlyIncome
                        newBudget.fixedMonthlyExpenses = Double(totalMonthly)
                        newBudget.currencyString = currency.rawValue
                        print ("test" , newBudget.fixedMonthlyExpenses)
                        print ("test" , newBudget.monthlyIncome)
                        model.addItem(item: newBudget)
                        youCanNavigate = true
                    }
                }
            
            
            if showError {
                Text("⚠️ Budget Name and Monthly Income are required!")
                    .foregroundColor(.red)
                    .padding(.top, 10)
            }
            
            
            
            Spacer()
            
                .navigationDestination(isPresented: $youCanNavigate) {
                    OverView(budget : newBudget)
                }
        }.onAppear {
            totalMonthly = budgetModel.getTotalMonthly(listOfExpenses: newBudget.expensesList)
            print("myTest" , newBudget.expensesList.count)
        }
        .onChange(of: expenses){
            totalMonthly = budgetModel.getTotalMonthly(listOfExpenses: newBudget.expensesList)
            print("myTest" , newBudget.expensesList.count)
        }
        
        
        
        
        
        
        
        
        
        
        
        .navigationBarBackButtonHidden(true)
    }
}


#Preview {
    
    BudgetCreator()
}
