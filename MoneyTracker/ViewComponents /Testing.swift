import SwiftUI
import SwiftData

struct Testing: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query private var budgets: [Budget]
    @Query private var Expense: [Expense]
    
    
    var body: some View {
        let model = DatabaseManager<Budget>(model: modelContext)
        
        
        VStack {
            Text("Add Budget")
                .onTapGesture {
                    let newBudget = Budget(
                        budgetname: "hi", monthlyIncome: 4000, currency: .Dollar
                    )
                    model.addItem(item: newBudget)
                }
        }

        VStack {
            ForEach(budgets) { budget in
                Text(budget.budgetname)
            }
            
            Text("Delete all")
                .onTapGesture {
                    for budget in budgets {
                        model.deleteItem(item: budget)
                    }
                }
        }
        .onAppear {
            print("Budget Count: \(budgets.count)")
             for budget in budgets {
                 print(budget.budgetname)
             }
            
            print("expense Count: \(Expense.count)")
            for expense in Expense {
                print(expense.name)
                print(expense.amount)
                print(expense.categoryRaw)
            }
        }
    }
}

#Preview {
    Testing()
}
