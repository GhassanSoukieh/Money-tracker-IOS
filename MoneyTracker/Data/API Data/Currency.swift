//
//  Currency.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-02.
//

import Foundation


enum Currency : String , CaseIterable, Codable {
    case Dollar = "$"
    case Euro = "€"
    case Pound = "£"
    case SwedishKrona = "kr"
    
    static func from(string: String) -> Currency? {
        return Currency.allCases.first { $0.rawValue == string }
    }
    
    static var allCases: [Currency] = [.Dollar, .Euro, .Pound, .SwedishKrona]

    var currentCorrency: String {
        switch self {
        case .Dollar:
            return "USD"
        case .Euro:
            return "EUR"
        case .Pound:
            return "GBP"
        case .SwedishKrona:
            return "SEK"
        }
    }
}
