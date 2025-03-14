import SwiftUI

struct ExpenseDetails: View {
    @Binding var expense: Expense
    @Binding var isShowing: Bool
    @State private var viewModel: ExpenseDetailsViewModel
    
    init(expense: Binding<Expense>, isShowing: Binding<Bool>) {
        _expense = expense
        _isShowing = isShowing
        _viewModel = State(initialValue: ExpenseDetailsViewModel(expense: expense.wrappedValue))
    }
    
    var body: some View {
        VStack{
            HStack{
                VStack{
                    Text("Name: ")
                    Text("Amount: ")
                    Text("Date: ")
                    Text("Category:")
                }
                
                Spacer()
                VStack(){
                    Text(expense.name)
                    HStack{
                        Text(Int (expense.amount).description)
                        Text(CurrentBudget.currentBudget?.currencyString ?? "$")
                    }
                    Text(expense.date.formatted(date: .numeric, time: .omitted))
                    Text(expense.categoryRaw)
                }
                
            }
            .padding()
            

            
            HStack{
                Text("Transactions by:")
                Spacer()
                ForEach(expense.paidBy, id: \.self) { person in
                    VStack{
                        HStack{
                            Text(person.name)
                            Text(",")
                            Text(String(person.amount))
                        }
                    }
                }
            }
            .padding()

            // Update the slider to show remaining amount
            VStack(alignment: .leading) {
                HStack {
                    Text("Amount left:")
                    Spacer()
                    Text(viewModel.formatCurrency(viewModel.remainingAmount))
                }
                .font(.caption)
                
                Slider(value: $viewModel.sliderValue, in: 0...viewModel.remainingAmount)
                    .disabled(viewModel.isFullyPaid)
                    .onChange(of: viewModel.sliderValue) { oldValue, newValue in
                        // Logic could be added here if needed
                    }
                
                HStack {
                    Text("Pay:")
                    Spacer()
                    Text(viewModel.formatCurrency(viewModel.sliderValue))
                }
                .font(.caption)
            }
            .padding(.horizontal)
            
            VStack(alignment: .leading) {
                Text("Notes:")
                TextEditor(text: $expense.notes)
                    .frame(height: 100)
                    .cornerRadius(8)
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray, lineWidth: 1))
            }
            .padding()
            
            HStack{
                Button(action: {
                    // Save button functionality - add payment and update
                    viewModel.savePayment()
                }, label: {
                    Text("Save")
                })
                
                Spacer()
                
                Button(action: {
                    isShowing.toggle()
                }, label: {
                    Text("Dismiss")
                })
            }
            .padding()
        }
        .onAppear {
            // Refresh calculations when view appears
            viewModel.calculateRemainingAmount()
        }
    }
}

// Preview remains the same as your original code
#Preview {
    ExpenseDetails(expense: .constant(Expense(
        name: "Groceries",
        amount: 75.50,
        category: .food,
        id: UUID(),
        date: Date()
    )), isShowing: .constant(true))
}
