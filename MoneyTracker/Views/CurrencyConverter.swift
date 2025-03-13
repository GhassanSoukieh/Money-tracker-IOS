import SwiftUI

struct CurrencyConverter: View {
    @State var viewModel: CurrencyConverterViewModel?
    @State var navigateToOverview: Bool = false
    
    var body: some View {
        ZStack {
            
            VStack(spacing: 20) {
                Text("Convert your budget")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                
                Text("Select a currency:")
                    .font(.headline)
                    .foregroundColor(.black.opacity(0.8))
                
                // Buttons for each currency
                ForEach(Currency.allCases, id: \.rawValue) { currency in
                    Button(action: {
                        viewModel?.convertCurrency(to: currency.rawValue)
                        navigateToOverview = true
                        
                    }) {
                        Text(currency.rawValue)
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.blue)
                            .cornerRadius(10)
                            .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 4)
                    }
                    .padding(.horizontal, 40)
                }
            }
            .padding()
        }
        .task {
            if (CurrentBudget.currentBudget != nil){
                viewModel = await CurrencyConverterViewModel()
            }
        }
        
        NavigationLink(destination: OverView(), isActive: $navigateToOverview) {
            EmptyView()
        }
    }
}


#Preview {
    CurrencyConverter()
}
