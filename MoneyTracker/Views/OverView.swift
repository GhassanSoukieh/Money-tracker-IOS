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
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Expense.date, order: .forward) private var expenses: [Expense]
    @Query private var budgets : [Budget]
    @State var isEmpty: Bool
    
    init(){
        //Container.initialize()
        let budgets2: [Budget] = Container.fetchItems()
        isEmpty = budgets2.isEmpty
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
                            .frame(width: geometry.size.width*0.92*CGFloat(overviewModel.progression), height: 30)
                            .cornerRadius(30)
                            .padding()
                            .foregroundColor(.blue)
                        
                        Text("\(Int(overviewModel.restOfBudget)) \(overviewModel.currency)").zIndex(2)
                            .foregroundColor(.white)
                            .font(.system(size: 14))
                            .padding(.trailing, 5)
                            .position(x: geometry.size.width / 2, y: 30)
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
                if overviewModel.isShowingLobby {
                    Lobby(done: $overviewModel.isShowingLobby)
                        .frame(height: 400)
                        .padding()
                        .zIndex(500)
                        .background(Color.gray)
                        .cornerRadius(30)
                }
                
                if !User.shared.handledInvites && !User.shared.invites.isEmpty {
                    BudgetInvitations()
                        .frame(height: 400)
                        .padding()
                        .zIndex(500)
                        .background(Color.gray)
                        .cornerRadius(30)
                }
            }
            
        }
        
        .onAppear(){
            
            print("I am being called")
            if(CurrentBudget.currentBudget == nil){
                overviewModel.navigatToBudgetCreation = true
            }else {
                overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget!)
            }
            
            
        }
        
        .onChange(of: expenses){
            overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget ?? Budget())
        }
        .onChange(of: budgets){
            overviewModel.setBudgetToTheModel(budget: CurrentBudget.currentBudget ?? Budget())
            isEmpty = overviewModel.budgetsEmpty
        }
        .alert("No Budgets", isPresented: $isEmpty) {
            Button("Got it") {
                isEmpty = false
                overviewModel.navigatToBudgetCreation = true
            }
        } message: {
            Text("There is no budget to display, you will be navigated to the creation menu")
        }
        
        
        
    }
}




