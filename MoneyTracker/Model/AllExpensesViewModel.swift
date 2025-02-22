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
    var timeFilter: TimeFilters = .today
    var category: Categories = .all
    var expenses: [Expense] = []
    /*
    func setTimerFilter(timeFilter: TimeFilters){
        self.timeFilter = timeFilter
    }
    
    func setCategory (category: Categories){
        self.category = category
    }
    */
    func fetchExpenses (){
        print()
        DataHandlar.expenseHandlar.fetchAllItems()
        let filteredByCategory = DataHandlar.expenseHandlar.filteredListings(keyPath: \Expense.categoryRaw, value: self.category.rawValue, listingSize: 0)
        let range = timeFilter.dateRange()
        let filteredItems = DataHandlar.expenseHandlar.filterExpenseByDate(expenses: filteredByCategory, startDate: range.start, endDate: range.end)
        self.expenses = filteredItems
    }
    
}




