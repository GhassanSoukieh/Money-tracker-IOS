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
}


