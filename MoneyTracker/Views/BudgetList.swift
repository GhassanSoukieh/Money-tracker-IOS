import SwiftUI
import SwiftData



struct BudgetList: View {
    @Query private var budgets : [Budget]
    @State var showAlert = false
    @State var budgetToDelete : Budget?
    
    
    
    
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Budgets")
                    .font(.headline)
                    .foregroundColor(.primary)) {
                        ForEach(budgets, id: \.self) { budget in
                            NavigationLink(destination: BudgetCreator(budget: budget)) {
                                HStack {
                                    Image(systemName: "pencil.circle")
                                        .foregroundColor(.blue)
                                    
                                    Text(budget.budgetName)
                                        .font(.body)
                                        .foregroundColor(.primary)
                                    
                                    Spacer()
                                    
                                    Image(systemName: "trash")
                                        .foregroundColor(.red)
                                        .onTapGesture {
                                            showAlert = true
                                            budgetToDelete = budget
                                            
                                        }.zIndex(4)
                                }
                                .padding(.vertical, 5)
                            }
                        }
                    }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Budget List")
        .alert(isPresented: $showAlert) {
            Alert(
                title : Text("Delete Budget"),
                message: Text("Are you sure you want to delete this budget?"),
                primaryButton: .destructive(Text("Delete")) {
                    DataHandlar.budgetHandlar.deleteItem(item: budgetToDelete!)
                    CurrentBudget.currentBudget = budgets.first
                },
                secondaryButton: .cancel(Text("Cancel"))
            )
        }
    }
}



#Preview {
    let budgetSample = Budget (
        budgetName : "sample",
        monthlyIncome : 10000,
        currency : Currency.Dollar
    )
    HStack {
        
        Image(systemName: "pencil.circle")
        Text(budgetSample.budgetName)
            .font(.body)
            .foregroundColor(.primary)
        Spacer()
        Image(systemName: "trash")
    }
    .padding(40)
}

