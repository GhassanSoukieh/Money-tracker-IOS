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
    @State var overviewModel = OverviewModel()
    
    
    init (budget : Budget){
        self.budget = budget
        overviewModel.setBudgetToTheModel(budget: budget)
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
            Text("Overview") //Hi
                .font(.system(size: 40))
                .navigationBarBackButtonHidden(true)
            
            Spacer()
                .frame(height: 30)
            Text ("\(overviewModel.budgetName)")
                .font(.system(size: 20))
            
            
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
                plusExpense(budget: budget).zIndex(2) // Now this should work correctly
                ListOfExpenses(expenses: overviewModel.listOfTheMonth, budget: budget).zIndex(1)
            }
            
            NavBar(budget : budget)
            
        } /// ************** This section sucks *******************************************************************
        .onChange(of : expenses ){
            overviewModel.setBudgetToTheModel(budget: budget)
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
