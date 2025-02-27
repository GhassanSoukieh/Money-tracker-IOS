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
    
    
    @State var overviewModel = OverviewModel()
    
    
    init (budget : Budget){
        CurrentBudget.currentBudget = budget
        overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
    }
    
    
    
    
    // Database section: ----------------------------------------
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Expense.date, order: .forward) private var expenses: [Expense]
    @Query private var budgets : [Budget]
    //---------------------------------------------------------
    //----------------------- Graphical interface -----------------
    
    var body: some View {
        
        
        //Get the budget from the database and create the needed variables:
        
        
        //-------------------------------------------------------------
        
        //The graphic starts here  :
        
        NavigationStack {
            Text("Overview")
                .font(.system(size: 40))
                .navigationBarBackButtonHidden(true)
            
            Spacer()
                .frame(height: 30)
            
            HStack{
                Menu {
                    ForEach(budgets, id: \.self) { budget in
                        
                        
                        Button(budget.budgetName) {
                            CurrentBudget.configure(budget: budget)
                            overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
                        }
                        
                        .padding()
                    }
                    
                    
                    NavigationLink(destination: BudgetCreator()){
                        HStack(alignment: .center){
                            Spacer()
                            Image (systemName: "plus")
                            Spacer()
                                .foregroundStyle(.blue)
                        }
                    }
                } label: {
                    Text(overviewModel.budgetName)
                        .font(.system(size: 20))
                }
            }
            
            Text("\(overviewModel.currentMonthAsString)")
                .foregroundColor(.gray)
                .font(.system(size: 18))
            Spacer()
                .frame(height: 35)
            
            HStack(spacing: 30) {
                Image(systemName: "triangle.fill")
                    .rotationEffect(.degrees(270))
                    .font(.system(size: 20))
                    .onTapGesture {
                        overviewModel.changeToPreviousMonth()
                    }
                
                Text ("\(overviewModel.budgetDisplay) \(overviewModel.currency)")
                    .font(.system(size: 40))
                
                Image(systemName: "triangle.fill")
                    .rotationEffect(.degrees(90))
                    .font(.system(size: 20))
                    .onTapGesture {
                        overviewModel.changeToNextMonth()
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
                                    .frame(width: geometry.size.width * CGFloat(overviewModel.progression) * 0.9)
                            }.padding(2)
                        }
                }
                
                Rectangle()
                //Progression percentage to passed into this
                    .frame(width: geometry.size.width*0.92*CGFloat(overviewModel.progression), height: 30)
                    .cornerRadius(30)
                    .padding()
                    .foregroundColor(.blue)
                    .overlay {
                        Text("\(Int(overviewModel.restOfBudget)) \(overviewModel.currency)").zIndex(2)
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
                plusExpense(budget: overviewModel.targtedBudgt).zIndex(2)
                
                ListOfExpenses(expenses: overviewModel.listOfTheMonth, budget: overviewModel.targtedBudgt).zIndex(1)
            }
            
            NavBar(budget : CurrentBudget.currentBudget!)
                .onChange(of : expenses ){
                    overviewModel.setBudgetToTheModel(budget: overviewModel.targtedBudgt)
                }
        }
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





