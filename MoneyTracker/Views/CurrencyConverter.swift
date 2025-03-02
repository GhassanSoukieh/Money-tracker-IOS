//
//  CurrencyConverter.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-02.
//

import SwiftUI

struct CurrencyConverter: View {
    @State var viewModel: CurrencyConverterViewModel?
    var body: some View {
        VStack{
            ForEach(Currency.allCases, id: \.rawValue) {currency in
                Button(action: {
                    viewModel?.convertCurrency(to: currency.rawValue)
                },label: {
                    Text(currency.rawValue)
                })
            }
        }
        .task {
            viewModel = await CurrencyConverterViewModel()
        }
        
    }
}

#Preview {
    CurrencyConverter()
}
