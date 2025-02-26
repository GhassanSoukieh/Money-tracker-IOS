//
//  CurrentBudget.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-20.
//

import Foundation
import SwiftData
import SwiftUI

@Observable
class CurrentBudget{
    static var currentBudget : Budget?
    
    static func configure(budget: Budget){
        self.currentBudget = budget
    }
}

