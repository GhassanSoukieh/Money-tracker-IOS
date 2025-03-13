//
//  AllExpenses.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-20.
//


/*
 case today = "Today"
 case thisWeek = "This Week"
 case thisMonth = "This Month"
 case lastThreeMonths = "Last Three Months"
 case lastHalfYear = "Last Half Year"
 case lastYear = "Last Year"
 */

import SwiftUI
import SwiftData

struct AllExpenses: View {
    
    @State var viewModel = AllExpenseViewModel()
    
    var body: some View {
        Spacer()
            .frame(height: 30)
        HStack{
            
            Spacer()
            
            Menu() {
                
                Button("All items") {viewModel.category = .all}
                Button("Food") {viewModel.category = .food}
                Button("Entertainment") {viewModel.category = .entertainment}
                Button("Clothing") {viewModel.category = .clothing}
                Button("Other") {viewModel.category = .other}
            } label: {
                Text(viewModel.category.rawValue)
                
                    .padding(.vertical, 4)
                    .padding(.horizontal, 36)
                    .background(RoundedRectangle(cornerRadius: 40)
                        .stroke(Color.blue.opacity(0.7), lineWidth: 1))
            }
            
            Spacer()
            
            Menu() {
                
                Button("today") {viewModel.timeFilter = .today}
                Button("this Week") {viewModel.timeFilter = .thisWeek}
                Button("this Month") {viewModel.timeFilter = .thisMonth}
                Button("last Three Months") {viewModel.timeFilter = .lastThreeMonths}
                Button("last Half Year") {viewModel.timeFilter = .lastHalfYear}
                Button("last Year") {viewModel.timeFilter = .lastYear}
            } label: {
                Text(viewModel.timeFilter.rawValue)
                    .padding(.vertical, 4)
                    .padding(.horizontal, 36)
                    .background(RoundedRectangle(cornerRadius: 40)
                        .stroke(Color.blue.opacity(0.7), lineWidth: 1))
            }
            
            Spacer()
        }
        ZStack {
            ForEach(Array(viewModel.chartInfo.dropFirst().enumerated()), id: \.offset) { (index,chart) in
                let color = Colors.allCases[index%(Colors.allCases.count-1)]
                expenseChartComponent(progress: CGFloat(chart.propotion), color: color, text: chart.category.rawValue, rotation: chart.rotation, textRotation: chart.indexer)
            }
            .onAppear{
                
                viewModel.chartHandlar()
            }
            
            
        }
        .frame(width: 150)
        
        ListOfExpenses(expenses: viewModel.expenses, budget: CurrentBudget.currentBudget ?? Budget())
            .onAppear{
                if CurrentBudget.currentBudget != nil{
                    viewModel.fetchExpenses()
                    viewModel.chartHandlar()
                }
                
            }
          
        
        NavBar()
            .navigationBarBackButtonHidden(true)
         
    }
}

#Preview {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Expense.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        
        do {
            let modelContainer = try ModelContainer(for: schema, configurations: [modelConfiguration])
            
            DataHandlar.initialize(modelContext: modelContainer.mainContext)
            
            let dataBaseManager = DatabaseManager<Expense>(model: modelContainer.mainContext)
            let dummyData = Expense(name: "Lunch at Restaurant", amount: 45.00, category: .food)
            dataBaseManager.addItem(item: dummyData)
            
            return modelContainer
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    
    //DatabaseManager.addItem()
    AllExpenses()
        .modelContainer(sharedModelContainer)
    
}
