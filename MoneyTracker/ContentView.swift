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
                    FirestoreDBManager.shared.fetchBudget(budgetId: UUID(uuidString: "A53C8B50-5FEB-4529-A16A-587034BFF16D")!)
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
