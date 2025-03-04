//
//  CurrencyFetcher.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-02.
//

import Foundation

class CurrencyFetcher {
    private let baseURL = "https://open.er-api.com/v6/latest/"
    private let ratingFrom: String
    private var fullURL: String
    private(set) var currencyConversionRates: CurrencyResponse?
    var currencyRates: [Currency: Double] = [:]
    init(ratingFrom: String) {
        self.ratingFrom = ratingFrom
        fullURL = "\(baseURL)\(ratingFrom)"
        
    }
    
    func fetchRates() async throws  {
        
        if let response: CurrencyResponse = try? await DataFetcher.fetchData(from: fullURL){
            currencyConversionRates = response
            for currency in Currency.allCases {
                if let rate = response.rates[currency.currentCorrency] {
                    currencyRates[currency] = rate
                }
            }
        }else{
            print("Failed to fetch data")
        }
    }
}
