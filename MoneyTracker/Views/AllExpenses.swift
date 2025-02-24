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
    //@State var progress: Float = 0.4
    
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
        /*
        Spacer()
            .frame(height: 75)
         */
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
        ListOfExpenses(expenses: viewModel.expenses)
            .onAppear{
                viewModel.fetchExpenses()
                viewModel.chartHandlar()
            }
        
        
        
        
    }
}

#Preview {
    /*
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try? ModelContainer(for: Expense.self, configurations: config)
    let modelContext = container!.mainContext
    DataHandlar.initialize(modelContext: modelContext)
    let dataBaseManager = DatabaseManager<Expense>(model: container!.mainContext)
    let dummyData = Expense(name: "Lunch at Restaurant", amount: 45.00, category: .food)
    //DatabaseManager.addItem()
    AllExpenses()
        .modelContainer(container!)
     */
}
