//
//  ContentView.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI
import SwiftData

let budgetNew = Budget()

struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @Query private var expenses: [Expense]
    @Query private var budgets: [Budget]
    let dataHandlar = DataHandlar()
    var body: some View {
        VStack{
            OverView()
                .onAppear(){
                    Container.initialize()
                    if let budget = budgets.first{
                        CurrentBudget.currentBudget = budget
                        //budget.addToFirebase()
                        
                    }
                    
                }
            
                .task {
                    let budget = budgets.first
                    
                    //await budget!.deleteFromFirebase()
                }
            
        }
        .onAppear{
            DataHandlar.initialize(modelContext: modelContext)
            dataHandlar.setCurrentBudget()
        }
    }
}

#Preview {
    ContentView()
}
