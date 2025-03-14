//
//  SharedBudget.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-13.
//

import SwiftUI

struct SharedBudget: View {
    @State var viewModel = SharedBudgetVM()
    var body: some View {
        ZStack {
            VStack {
                HStack{
                    VStack{
                        Text("Overview")
                            .font(.system(size: 40))
                            .navigationBarBackButtonHidden(true)
                            .padding()
                        
                        
                        Menu {
                            ForEach(User.currentUser().budgets, id: \.self) { budget in
                                Button(budget.budgetName) {
                                    viewModel.selectBudget(budget: budget)
                                }
                                .padding()
                            }
                            Button(action: {
                                withAnimation{
                                    viewModel.navigateToBudgetCreation = true
                                }
                                
                                
                            }) {
                                HStack(alignment: .center){
                                    Image(systemName: "plus")
                                }
                                .foregroundStyle(.blue)
                            }
                        } label: {
                            Text("Users")
                                .font(.system(size: 20))
                        }
                        .padding()
                        HStack{
                            Menu {
                                ForEach(User.currentUser().budgets, id: \.self) { budget in
                                    Button(budget.budgetName) {
                                        viewModel.selectBudget(budget: budget)
                                    }
                                    .padding()
                                }
                                Button(action: {
                                    withAnimation{
                                        viewModel.navigateToBudgetCreation = true
                                    }
                                    
                                    
                                }) {
                                    HStack(alignment: .center){
                                        Image(systemName: "plus")
                                    }
                                    .foregroundStyle(.blue)
                                }
                            } label: {
                                Text(viewModel.budgetName.isEmpty ? "Select Budget" : viewModel.budgetName)
                                    .font(.system(size: 20))
                            }
                            
                            Image(systemName: "plus.circle")
                                .foregroundColor(.blue)
                                .onTapGesture {
                                    viewModel.isShowingLobby.toggle()
                                    print("Should be showing the lobby")
                                }
                        }
                        
                        Text("\(viewModel.currentMonthAsString)")
                            .foregroundColor(.gray)
                            .font(.system(size: 18))
                        
                        Button(action: {
                            viewModel.changToCurrentMonth()
                        }) {
                            Image(systemName: "calendar.circle")
                                .font(.system(size: 20))
                        }
                    }
                    
                    ZStack {
                        ForEach(Array(viewModel.chartInfo.dropFirst().enumerated()), id: \.offset) { (index,chart) in
                            let color = Colors.allCases[index%(Colors.allCases.count-1)]
                            expenseChartComponent(progress: CGFloat(chart.propotion), color: color, text: chart.category.rawValue, rotation: chart.rotation, textRotation: chart.indexer)
                        }
                        .onAppear{
                            viewModel.chartHandler()
                        }
                    }
                    .frame(width: 150)
                }
                .padding(.leading)
                
                HStack() {
                    Text("Transactions:")
                        .padding()
                        .font(.system(size: 25))
                    Spacer()
                }
                
                VStack {
                    plusExpense()
                    ListOfExpenses(expenses: viewModel.listOfTheMonth, budget: CurrentBudget.currentBudget ?? Budget()).zIndex(1)
                }

                NavBar()

            }

        }
        
    }
}

#Preview {
    SharedBudget()
}
