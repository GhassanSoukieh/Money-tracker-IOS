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
    @State var isEmpty: Bool
    @Binding var handledInvites: Bool
    @Binding var hasInvitations: Bool
    
    init(){
        //Container.initialize()
        let budgets2: [Budget] = Container.fetchItems()
        isEmpty = budgets2.isEmpty
        _handledInvites = Binding( get: {User.currentUser().handledInvites}, set: {User.currentUser().handledInvites = $0})
        _hasInvitations = Binding(get: {User.currentUser().invites.count > 0}, set: {_ in} )
    }
    
    
    var body: some View {
        NavigationStack {
            ZStack{
                VStack{
                    
                    Text("Overview")
                        .font(.system(size: 40))
                        .navigationBarBackButtonHidden(true)
                    
                    Spacer()
                        .frame(height: 30)
                    
                    OverViewHeader(overviewModel: $overviewModel)
                    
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
                    
                    
                    ProgressionBar(progression: $overviewModel.progression,
                                   restOfBudget: Binding(get: {overviewModel.restOfBudget}, set: {_ in}), currency: $overviewModel.currency)
                        .frame(height: 40)
                    Spacer()
                        .frame(height: 50)
                    
                    HStack(){
                        Text("Payments")
                            .padding()
                            .font(.system(size: 25))
                        Spacer()
                    }
                    
                    VStack {
                        plusExpense().zIndex(2)
                        
                        ListOfExpenses(expenses: overviewModel.listOfTheMonth, budget: CurrentBudget.currentBudget ?? Budget()).zIndex(1)
                    }
                    
                    NavigationLink(destination: BudgetCreator(), isActive: Binding(
                        get: {overviewModel.navigatToBudgetCreation},
                        set: {overviewModel.navigatToBudgetCreation = $0})) {
                            EmptyView()
                        }
                    
                    NavBar()
                        .onChange(of : budgets ){
                            if(CurrentBudget.currentBudget == nil){
                                overviewModel.navigatToBudgetCreation = true
                            }else{
                                overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
                            }
                            
                        }
                }
                .alert("No Budgets", isPresented: $isEmpty) {
                    Button("Got it") {
                        isEmpty = false
                        overviewModel.navigatToBudgetCreation = true
                    }
                    
                    Button("Log in"){
                        
                    }
                } message: {
                    Text("There is no budget to display, you will be navigated to the creation menu")
                }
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
            
        }
        
        .onAppear(){
            
            print("I am being called")
            if(CurrentBudget.currentBudget == nil){
                //overviewModel.navigatToBudgetCreation = true
            }else {
                overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
            }
            
            
        }
        
        .onChange(of: expenses){
            overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget ?? Budget())
        }
        .onChange(of: budgets){
            overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget ?? Budget())
            
            if overviewModel.budgetsEmpty {
                overviewModel.navigatToBudgetCreation = false
                    isEmpty = true
                }
        }

        
        
        
    }
}




