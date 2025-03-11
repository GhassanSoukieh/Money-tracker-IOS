//
//  OverViewHeader.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-11.
//

import SwiftUI
import SwiftData
struct OverViewHeader: View {
    @Query private var budgets : [Budget]
    @Binding var overviewModel : OverviewModel
    var body: some View {
        HStack{
            Menu {
                ForEach(budgets, id: \.self) { budget in
                    Button(budget.budgetName) {
                        CurrentBudget.configure(budget: budget)
                        CurrentBudget.currentBudget = budget
                        overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
                        print ("when selcting" , CurrentBudget.currentBudget!.budgetName)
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
            Image(systemName: "plus.circle")
                .foregroundColor(.blue)
                .onTapGesture {
                    overviewModel.isShowingLobby.toggle()
                    print("Should be showing the lobby")
                }
        }
    }
}
/*
#Preview {
    OverViewHeader()
}
*/ 
