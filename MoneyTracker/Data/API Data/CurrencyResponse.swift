//
//  CurrencyResponse.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-02.
//

import Foundation


struct CurrencyResponse: Decodable {
   
    let rates: [String: Double]
}
