//
//  ExpenseManager.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-28.
//

import Foundation
import SwiftData

class ExpenseManager {
    var expenses : [Expense] = []
    
    func filterExpenseByCategory(expenses: [Expense], category : Categories) -> [Expense]{
        return expenses.filter{$0.category == category || category == .all}
    }
    func filterExpenseByDate(expenses: [Expense], startDate: Date, endDate: Date) -> [Expense]{
        return expenses.filter{startDate<$0.date && $0.date < endDate}
    }
    
}
