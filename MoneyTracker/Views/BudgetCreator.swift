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
    @State var youCanNavigate : Bool = false
    @State var showError : Bool = false
    @State var viewModel: BudgetCreatorViewModel
    @State var currency: Currency = .Dollar
    //---------------------------------------------
    
    let font = FontStyle()
    
    init(budget: Budget){
        viewModel = BudgetCreatorViewModel(budget: budget)
    }
    init () {
        viewModel = BudgetCreatorViewModel()
    }
    
    var body: some View {
        NavigationStack{
            VStack {
                Text("Budget")
                    .font(Font.custom(font.fontStyle, size: 42))
                Text("Creator")
                    .font(Font.custom(font.fontStyle, size: 42))
                
                InputTemplate(title: "Budget Name", value: Binding(
                    get: {viewModel.budgetName},
                    set: {viewModel.budgetName = $0}
                ))
                
                InputTemplate(title: "Monthly Income", value: Binding(
                    get: {viewModel.monthlyIncome},
                    set: {viewModel.monthlyIncome = $0}
                ))
                
                
                Picker("Currency", selection: Binding(
                    get: {viewModel.currency},
                    set: {viewModel.currency = $0}
                )) {
                    Text("Dollar").tag(Currency.Dollar)
                    Text("Euro").tag(Currency.Euro)
                    Text("Pound").tag(Currency.Pound)
                    Text("Swedish krona").tag(Currency.SwedishKrona)
                }
                .padding(1)
                .frame(width: UIScreen.main.bounds.width * 0.9)
                .background(Color.gray.opacity(0.2))
                .cornerRadius(20)
                
                
                NavigationLink(destination: MonthlyExpensesInput(newBudget: Binding(
                    get: {viewModel.newBudget},
                    set: {viewModel.newBudget = $0}))){
                        VStack {
                            Text("Set fixed monthly expenses")
                            
                            Text("Total \(Int(viewModel.totalMonthly)) \(viewModel.currency.rawValue)")
                                .foregroundColor(.black)
                            
                        }
                        .padding()
                        .frame(width: UIScreen.main.bounds.width * 0.9)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(20)
                        
                    }
            }
            
            Text("Create")
                .padding(.horizontal , 30)
                .padding(.vertical , 10)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                .onTapGesture {
                    if (viewModel.budgetName.isEmpty || viewModel.monthlyIncome.isZero){
                        showError = true
                    }
                    else {
                        viewModel.setBudget()
                        for expense in viewModel.newBudget.expensesList {
                            expense.setBudget(budget: viewModel.newBudget)
                            DataHandlar.expenseHandlar.addItem(item: expense)
                        }
                        
                        DataHandlar.budgetHandlar.addItem(item: viewModel.newBudget)
                        CurrentBudget.currentBudget = viewModel.newBudget
                        User.shared.Budgets.append(CurrentBudget.currentBudget!)
                        print ("Before navigation" , CurrentBudget.currentBudget!.budgetName)
                        youCanNavigate = true
                    }
                }
            
            if showError {
                Text("Budget Name and Monthly Income are required!")
                    .foregroundColor(.red)
                    .padding(.top, 10)
            }
            Spacer()
            
               
            
        }.onAppear {
            viewModel.calculateTotal()
            //print ("Show the current budget : ", CurrentBudget.currentBudget!.budgetName)
        }
        .onChange(of: viewModel.newBudget.expensesList){
            viewModel.calculateTotal()
        }
        .navigationBarBackButtonHidden(true)
        
        .navigationDestination(isPresented: $youCanNavigate) {
            OverView()
        }
    }
}


#Preview {
    
    BudgetCreator()
}
