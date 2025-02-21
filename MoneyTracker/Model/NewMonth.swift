//
//  NewMonth.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-20.
//

import Foundation
import SwiftData

class NewMonth{
    let dataBaseManager: DatabaseManager <Budget>
    
    init(model: ModelContext) {
        self.dataBaseManager = DatabaseManager(model: model)
    }
    
    func newMonth(){
        let currentDay = Calendar.current.component(.day, from: Date())
        if currentDay == 1 {
            dataBaseManager.fetchAllItems()
            let lastBudget = dataBaseManager.allItems.last
            let newItems = lastBudget?.expensesOfBudget.filter{$0.categoryRaw != "Monthly"}
            let newBudget = lastBudget
            newBudget?.expensesOfBudget = newItems!
            print("Trying to create a new budget because of a new date")
            dataBaseManager.addItem(item: newBudget!)
        }
    }
}
