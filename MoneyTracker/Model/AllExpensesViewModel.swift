//
//  AllExpensesViewModel.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-21.
//

import Foundation
import SwiftData

@Observable
class AllExpenseViewModel {
    var timeFilter: TimeFilters = .today{
        didSet {
            fetchExpenses()
        }
    }
    var category: Categories = .all{
        didSet {
            fetchExpenses()
        }
    }
    var expenses: [Expense] = []
    
    func fetchExpenses (){
        print()
        DataHandlar.expenseHandlar.fetchAllItems()
        let filteredByCategory = DataHandlar.expenseHandlar.filteredListings(keyPath: \Expense.categoryRaw, value: self.category.rawValue, listingSize: 0)
        let range = timeFilter.dateRange()
        let filteredItems = DataHandlar.expenseHandlar.filterExpenseByDate(expenses: filteredByCategory, startDate: range.start, endDate: range.end)
        self.expenses = filteredItems
        print(self.expenses)
    }
    
}




