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
    @Query(sort: \Expense.date, order: .forward) private var expenses: [Expense]
    @Query private var budgets : [Budget]
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                if CurrentBudget.currentBudget == nil || budgets.isEmpty {
                    // No budgets view
                    VStack(spacing: 20) {
                        Text("No Budgets")
                            .font(.system(size: 40))
                            .padding(.bottom, 30)
                        
                        Text("You don't have any budgets yet")
                            .foregroundColor(.gray)
                            .font(.system(size: 18))
                        
                        Button(action: {
                            overviewModel.navigatToBudgetCreation = true
                        }) {
                            HStack {
                                Image(systemName: "plus.circle.fill")
                                    .font(.system(size: 20))
                                Text("Create Budget")
                                    .font(.headline)
                            }
                            .padding()
                            .foregroundColor(.white)
                            .background(Color.blue)
                            .cornerRadius(10)
                        }
                        .padding(.top, 30)
                        
                        Spacer()
                        
                        NavBar()
                    }
                    .padding()
                } else {
                    // Existing budget view
                    VStack {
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
                        }
                        
                        
                        
                        
                        Text("\(overviewModel.currentMonthAsString)")
                            .foregroundColor(.gray)
                            .font(.system(size: 18))
                        
                        Button(action: {
                            overviewModel.changToCurrentMonth()
                        }) {
                            Image(systemName: "calendar.circle")
                                .font(.system(size: 20))
                        }
                        
                        
                        HStack(spacing: 30) {
                            Image(systemName: "triangle.fill")
                                .rotationEffect(.degrees(270))
                                .font(.system(size: 20))
                                .onTapGesture {
                                    overviewModel.changeToPreviousMonth()
                                }
                            
                            Text ("\(overviewModel.BudgetDisplayMonthly) \(overviewModel.currency)")
                                .font(.system(size: 40))
                            
                            Image(systemName: "triangle.fill")
                                .rotationEffect(.degrees(90))
                                .font(.system(size: 20))
                                .onTapGesture {
                                    overviewModel.changeToNextMonth()
                                }
                        }
                        
                        ProgressionBar(progression: $overviewModel.progression,
                                       restOfBudget: Binding(get: {overviewModel.restOfBudget}, set: {_ in}), currency: $overviewModel.currency)
                        .frame(height: 40)
                        Spacer()
                            .frame(height: 50)
                        
                        HStack() {
                            Text("Payments")
                                .padding()
                                .font(.system(size: 25))
                            Spacer()
                        }
                        
                        VStack {
                            plusExpense().zIndex(2)
                            
                            ListOfExpenses(expenses: overviewModel.listOfTheMonth, budget: CurrentBudget.currentBudget ?? Budget()).zIndex(1)
                        }
                        
                        NavBar()
                    }
                }
                
                // Navigation link
                NavigationLink(destination: BudgetCreator(), isActive: Binding(
                    get: {overviewModel.navigatToBudgetCreation},
                    set: {overviewModel.navigatToBudgetCreation = $0})) {
                        EmptyView()
                    }
                
                // Overlay views
                if overviewModel.isShowingLobby || (!User.currentUser().handledInvites && !User.currentUser().invites.isEmpty) {
                    Color.black.opacity(0.5)
                        .ignoresSafeArea()
                        .zIndex(100)
                }
                
                if overviewModel.isShowingLobby {
                    Lobby(done: $overviewModel.isShowingLobby)
                        .frame(height: 400)
                        .padding()
                        .zIndex(500)
                        .background(Color.gray)
                        .cornerRadius(30)
                }
                
                if !User.currentUser().handledInvites && !User.currentUser().invites.isEmpty {
                    BudgetInvitations()
                        .frame(height: 400)
                        .padding()
                        .zIndex(500)
                        .background(Color.white)
                        .cornerRadius(30)
                }
            }
        }.navigationBarBackButtonHidden(true)
            .onAppear(){
                print("I am being called")
                if(CurrentBudget.currentBudget != nil) {
                    overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
                }
            }
            .onChange(of: expenses){
                if(CurrentBudget.currentBudget != nil) {
                    overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
                }
            }
            .onChange(of: budgets){
                if(CurrentBudget.currentBudget != nil) {
                    overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
                }
            }
    }
    
}




