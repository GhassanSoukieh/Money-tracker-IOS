//
//  OverView.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-11.
//

import SwiftUI
import SwiftData

var budgetSample = Budget(budgetName: "Sample", monthlyIncome: 2000, currency: .Dollar)

struct OverView: View {
    
    @State var budget : Budget
    
    init (budget : Budget){
        self.budget = budget
    }
    
    
    
    
    // Database section: ----------------------------------------
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Expense.date, order: .forward) private var expenses: [Expense]
    @Query private var budgets : [Budget]
    //---------------------------------------------------------
    @State var budgetAsNumber : Double = 0
    @State var budgetName : String = ""
    @State var budgetCurrecny : String = ""
    @State var restOfBudget : Double = 0
    @State var totalExpense : Double = 0 // from non monthly expenses
    @State var progression: Double = 0
    @State var dailyExpense : [Expense] = []
    @State private var currentMonth: Date = Date()
    
    
    
    
    
    
    //----------------------- Graphical interface -----------------
    
    var body: some View {
        
        
        //Get the budget from the database and create the needed variables:
        let overviewModel = OverviewModel(TargtedBudgt: budget)
        
        //-------------------------------------------------------------
        
        //The graphic starts here  :
        
        NavigationStack {
            Text("Overview") //Hi
                .font(.system(size: 40))
                .navigationBarBackButtonHidden(true)
            
            Spacer()
                .frame(height: 30)
            Text ("\(overviewModel.budgetName)")
                .font(.system(size: 20))
            
            
            Text("\(currentMonth.formatted(.dateTime.month()))")
                .foregroundColor(.gray)
                .font(.system(size: 18))
            Spacer()
                .frame(height: 35)
            
            HStack(spacing: 30) {
                Image(systemName: "triangle.fill")
                    .rotationEffect(.degrees(270))
                    .font(.system(size: 20))
                    .onTapGesture {
                        currentMonth = Calendar.current.date(byAdding: .month, value: -1, to: currentMonth) ?? currentMonth
                    }
                
                Text ("\(Int(budgetAsNumber)) \(overviewModel.currency)")
                    .font(.system(size: 40))
                
                Image(systemName: "triangle.fill")
                    .rotationEffect(.degrees(90))
                    .font(.system(size: 20))
                    .onTapGesture {
                        currentMonth = Calendar.current.date(byAdding: .month, value: 1, to: currentMonth) ?? currentMonth
                        
                    }
            }
            // rest of moneybar : -----------------------------------------
            GeometryReader {geometry in
                ZStack(alignment: .leading){
                    Rectangle()
                        .frame(height: 30)
                        .cornerRadius(30)
                        .padding()
                        .foregroundColor(.gray)
                        .overlay{
                            HStack{
                                Spacer()
                                    .frame(width: geometry.size.width * CGFloat(progression) * 0.9)
                                //Text("\(Int(totalExpense))")  we have a problem here.
                            }.padding(2)
                        }
                }
                
                Rectangle()
                //Progression percentage to passed into this
                    .frame(width: geometry.size.width*0.92*CGFloat(progression), height: 30)
                    .cornerRadius(30)
                    .padding()
                    .foregroundColor(.blue)
                    .overlay {
                        Text("\(Int(restOfBudget)) \(overviewModel.currency)").zIndex(2)
                            .foregroundColor(.white)
                            .font(.system(size: 14)) // Reduced font size
                            .padding(.trailing, 5)   // Added trailing padding
                        
                    }
            }
            .frame(height: 40)
            Spacer()
                .frame(height: 50)
            
            //----------------------------------------- end of the moneybar
            
            HStack(){
                Text("Payments")
                    .padding()
                    .font(.system(size: 25))
                Spacer()
            }
            
            //here we need some logic:
            VStack {
                plusExpense(budget: budget).zIndex(2) // Now this should work correctly
                ListOfExpenses(expenses: dailyExpense, budget: budget).zIndex(1)
            }
            
            NavBar(budget : budget)
            
        } /// ********************* This section sucks *******************************************************************
        .onAppear(){
            budgetAsNumber = overviewModel.budgetCalculator(budget: budget)
            budgetName = overviewModel.budgetName
            budgetCurrecny = overviewModel.currency
            
            dailyExpense = overviewModel.getExpensesForCurrentMonth(expenses: budget.expensesList , month: currentMonth)
            
            let (_, totalExpense) = overviewModel.getNonMonthy(listOfExpenses: budget.expensesList)
            restOfBudget = budgetAsNumber - totalExpense
            progression = overviewModel.calculateProgression(
                originalBudget: budgetAsNumber,
                currentBudget: restOfBudget
            )
            
        }
        
        .onChange(of: (expenses) ) {
            budgetAsNumber = overviewModel.budgetCalculator(budget: budget)
        
            budgetName = overviewModel.budgetName
            budgetCurrecny = overviewModel.currency
            
            dailyExpense = overviewModel.getExpensesForCurrentMonth(expenses: budget.expensesList , month: currentMonth)
            
            let (_, totalExpense) = overviewModel.getNonMonthy(listOfExpenses: budget.expensesList)
            restOfBudget = budgetAsNumber - totalExpense
            progression = overviewModel.calculateProgression(
                originalBudget: budgetAsNumber,
                currentBudget: restOfBudget
            )
            
        }
        .onChange(of: currentMonth) {
            budgetAsNumber = overviewModel.budgetCalculator(budget: budget)

            budgetName = overviewModel.budgetName
            budgetCurrecny = overviewModel.currency
            
            dailyExpense = overviewModel.getExpensesForCurrentMonth(expenses: budget.expensesList , month: currentMonth)
            
            let (_, totalExpense) = overviewModel.getNonMonthy(listOfExpenses: budget.expensesList)
            restOfBudget = budgetAsNumber - totalExpense
            progression = overviewModel.calculateProgression(
                originalBudget: budgetAsNumber,
                currentBudget: restOfBudget
            )
        }
        
        
        
        //---------------------- end of the views -----------------------
    }
}



#Preview {
    
    
    
    let budgetSample = Budget (
        budgetName : "sample",
        monthlyIncome : 10000,
        currency : Currency.Dollar
    )
    
    OverView(budget: budgetSample)
    
}



