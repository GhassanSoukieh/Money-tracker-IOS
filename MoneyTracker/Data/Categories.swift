//
//  Categories.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-21.
//

import Foundation



enum Categories : String , CaseIterable, Codable {
    
    case food = "Food"
    case transport = "Transport"
    case entertainment = "Entertainment"
    case clothing = "Clothing"
    case other = "Other"
    case monthly = "Monthly"
    case all = "All"
    
    
    static func categoryFromString (from: String) -> Categories{
        switch from{
        case Categories.food.rawValue: return .food
        case Categories.transport.rawValue: return .transport
        case Categories.entertainment.rawValue: return .entertainment
        case Categories.clothing.rawValue: return .clothing
        case Categories.other.rawValue: return .clothing
        case Categories.monthly.rawValue: return .monthly
        default: return .all
        }
    }
}


