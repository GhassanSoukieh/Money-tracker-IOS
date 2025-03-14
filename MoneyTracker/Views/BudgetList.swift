import SwiftUI
import SwiftData



struct BudgetList: View {
    @Query private var budgets : [Budget]
    @State var showAlert = false
    @State var budgetToDelete : Budget?
    @State var isEmpty : Bool
    @State var navigatToBudgetCreation = false
    
    init(){
        
        //Container.initialize()
        let budgets: [Budget] = Container.fetchItems()
        isEmpty = budgets.isEmpty
    }
    
    
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Budgets")
                    .font(.headline)
                    .foregroundColor(.primary)) {
                        ForEach(UserManager.shared.user.budgets, id: \.self) { budget in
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
            NavigationLink(destination: BudgetCreator(), isActive: $navigatToBudgetCreation) {
                EmptyView()
            }
            .alert("No Budgets", isPresented: $isEmpty) {
                Button("Got it") {
                    isEmpty = false
                    navigatToBudgetCreation = true
                }
            } message: {
                Text("There is no budget to display, you will be navigated to the creation menu")
            }
            .onChange(of: budgets){
                //Container.initialize()
                let budgets: [Budget] = Container.fetchItems()
                isEmpty = budgets.isEmpty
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
                    Task {
                        await budgetToDelete!.deleteFromFirebase()
                    }
                    CurrentBudget.currentBudget = UserManager.shared.user.budgets.first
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

