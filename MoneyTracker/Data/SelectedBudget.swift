//
//  SelectedBudget.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-18.
//

import Foundation
import SwiftData



//Swift Data does not support singeltons 
@Model
final class SelectedBudget {
    var selectedBudget: Budget?

    init(selectedBudget: Budget? = nil) {
        self.selectedBudget = selectedBudget
    }
}


