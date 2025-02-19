
import SwiftUI
import SwiftData





struct plusExpense: View {
    @Environment(\.modelContext) private var modelContext
    @State private var addingElement = false
    @State private var total : Float = 0
    @State private var expenses : [Expense] = []
    @Query private var expenses2 : [Expense]
    let font = FontStyle()
    
    init () {
        //_model = State(initialValue: InputModel(model: modelContext))
    }
    var body: some View {
        let model = DatabaseManager<Expense>(model: modelContext)
        
        
        Button {
            withAnimation{
                addingElement.toggle()
            }
            
        } label: {
            Image(systemName: "plus.circle.fill")
                .font(.system(size: 50))
        }
        
            .overlay{
                if (addingElement){
                    Color.black.opacity(0.15)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation{
                                addingElement.toggle()
                            }
                        }
                    VStack{
                        ExpenseInput(addingElement: $addingElement)
                    }
                    .padding()
                    .background()
                    .cornerRadius(15)
                }
                
                
                
            }
            .onAppear(){
                expenses = model.filteredListings(keyPath: \Expense.categoryRaw, value: Categories.monthly.rawValue, listingSize: 1)
                total = model.total
            }
        
            .onChange(of: expenses2){
                expenses = model.filteredListings(keyPath: \Expense.categoryRaw, value: Categories.monthly.rawValue, listingSize: 0)
                
                total = model.total
                print(expenses)
            }
    }
    
}
#Preview {
    plusExpense()
}
