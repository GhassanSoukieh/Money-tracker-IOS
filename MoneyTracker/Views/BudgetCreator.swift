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
    @Query private var budget: [Budget]
    //---------------------------------------------
    //TextField components:
    @State private var budgetName: String = ""
    @State private var monthlyIcon: Double = 0
    @State private var currency : Currency = .Dollar
    
    
    
    
    //---------------------------------------------
    
    let font = FontStyle()
    
    var body: some View {
        var model = BudgetCreatorModel(model: modelContext)
        
        
        VStack {
            Text("Budget")
                .font(Font.custom(font.fontStyle, size: 42))
            Text("Creator")
                .font(Font.custom(font.fontStyle, size: 42))
            
            InputTemplate(title: "Budget Name", value: $budgetName)
            InputTemplate(title: "monthly Icon", value: $monthlyIcon)
            
            
            Picker("Currency", selection: $currency) {
                Text("Dollar").tag(Currency.Dollar)
                Text("Euro").tag(Currency.Euro)
                Text("Pound").tag(Currency.Pound)
                Text("Swedish krona").tag(Currency.SwedishKrona)
            }
            .padding()
            .frame(width: UIScreen.main.bounds.width * 0.9)
            .background(Color.gray.opacity(0.2))
            .cornerRadius(20)
            
            
            
               Text("Add")
                   .padding(.horizontal , 30)
                   .padding(.vertical , 10)
                   .background(Color.blue)
                   .foregroundColor(.white)
                   .cornerRadius(10)
                   .onTapGesture {
                       var newBudget : Budget = Budget(budgetname: budgetName, monthlyIncome: monthlyIcon, currency: currency.rawValue)
                       model.addBudget(budget: newBudget)
                   }
               
           
            
            
            
            
            Spacer()
        }
    }
}

#Preview {
    BudgetCreator()
}
