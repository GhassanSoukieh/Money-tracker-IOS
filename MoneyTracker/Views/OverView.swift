//
//  OverView.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-11.
//

import SwiftUI
import SwiftData

var budgetSample = Budget(budgetname: "Sample", monthlyIncome: 2000, currency: .Dollar)

struct OverView: View {
    
    
    
    
    // Database section: ----------------------------------------
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Expense.date, order: .forward) private var expenses: [Expense]
    @Query private var budgets : [Budget]
    //---------------------------------------------------------
    @State var budgetAsNumber : Double = 0
    @State var budgetName : String = ""
    @State var budgetCurrecny : String = ""
    @State var restOfBudget : Double = 0
    @State var totalExpense : Double = 0
    @State var progression: Double = 0
    
    //----------------------- Graphical interface -----------------
    
    var body: some View {
        
        //Get the budget from the database and create the needed variables:
        let model = DatabaseManager<Budget>(model: modelContext)
        
        
        
        //-------------------------------------------------------------
        
        var nonMonthlyExpenses: [Expense] {  // Computed property
            let model = DatabaseManager<Expense>(model: modelContext)
            return model.getNonMonthy(listOfExpenses: expenses)
        }
        
        Text("Overview") //Hi
            .font(.system(size: 40))
            .navigationBarBackButtonHidden(true)
        Spacer()
            .frame(height: 30)
        Text ("\(budgetName)")
            .font(.system(size: 20))
            .onAppear(){
                if let firstBudget = budgets.first{
                    budgetName = firstBudget.budgetname
                }
            }
        Text("June")
            .foregroundColor(.gray)
            .font(.system(size: 18))
        Spacer()
            .frame(height: 35)
        HStack(spacing: 30) {
            Image(systemName: "triangle.fill")
                .rotationEffect(.degrees(270))
                .font(.system(size: 20))
            
            Text ("\(Int(budgetAsNumber)) \(budgetCurrecny)")
                .font(.system(size: 40))
                .onAppear(){
                    if let firstBudget = budgets.first{
                        budgetAsNumber = model.budgetCalculator(budget: firstBudget)
                        budgetCurrecny = firstBudget.currencyString
                        print ("Budget As Number: \(budgetAsNumber)")
                    }
                }
            
            Image(systemName: "triangle.fill")
                .rotationEffect(.degrees(90))
                .font(.system(size: 20))
        }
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
                            Text("500")
                                .onAppear(){
                                    
                                    
                                }
                        }
                    }
            }
            
            Rectangle()
            //Progression percentage to passed into this
                .frame(width: geometry.size.width*0.92*CGFloat(progression), height: 30)
                .cornerRadius(30)
                .padding()
                .foregroundColor(.blue)
                .overlay{
                    Text("\(Int(restOfBudget)) \(budgetCurrecny)")
                        .foregroundColor(.white)
                        .onAppear(){
                            if let firstBudget = budgets.first{
                                budgetAsNumber = model.budgetCalculator(budget: firstBudget)
                                restOfBudget = budgetAsNumber - totalExpense
                                progression = budgetAsNumber == 0 ? 0 : min(1, restOfBudget / budgetAsNumber)
                            }
                        }
                }
        }
        
        .frame(height: 40)
        Spacer()
            .frame(height: 50)
        HStack(){
            Text("Payments")
                .padding()
                .font(.system(size: 25))
            Spacer()
        }
        
        
        //here we need some logic:
        plusExpense().zIndex(4)
        
        ListOfExpenses(expenses: nonMonthlyExpenses)
        
        
        
        
        
        NavBar()
        
    }
}

#Preview {
    OverView()
}
