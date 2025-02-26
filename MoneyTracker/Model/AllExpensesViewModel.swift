//
//  AllExpensesViewModel.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-21.
//

import Foundation
import SwiftData
import SwiftUI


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
    var expenses: [Expense] = [] {
        didSet {
            chartHandlar()
        }
    }
    var chartInfo: [ChartInfo] = []
    @ObservationIgnored var chartRotation: CGFloat = 0
    
    func fetchExpenses (){
        let currentExpenses = CurrentBudget.currentBudget?.expensesList
        let filteredByCategory = DataHandlar.expenseHandlar.filterExpenseByCategory(expenses: currentExpenses!, category: self.category)
        let range = timeFilter.dateRange()
        let filteredByTime = DataHandlar.expenseHandlar.filterExpenseByDate(expenses: filteredByCategory, startDate: range.start, endDate: range.end)
        self.expenses = filteredByTime
    }
    
    func chartHandlar(){
        chartInfo.removeAll()
        chartInfo.append(ChartInfo(category: .all, count: 0, propotion: 1, rotation: 0, indexer: 0))
        expenses.enumerated().forEach{(index, expense) in
            chartInfo[0].count += 1
            if let index = chartInfo.firstIndex(where: {$0.category == expense.category}) {
                chartInfo[index].count += 1
            }else{
                chartInfo.append(ChartInfo(category: expense.category, count: 1, propotion: 1 / chartInfo[0].count, rotation: 0,indexer: 0))
            }
        }
        var totalRotation: Float = 0
        chartInfo.enumerated().forEach{(index, category) in
            chartInfo[index].propotion = chartInfo[index].count / chartInfo[0].count
            print (chartInfo[index].propotion)
            switch index{
            case 0:
                return
            case 1:
                chartInfo[index].rotation = 0
                chartInfo[index].indexer = CGFloat((chartInfo[index].propotion * 360) / 2)
                totalRotation = chartInfo[index].propotion * 360
            default:
                chartInfo[index].rotation = CGFloat(totalRotation)
                print (chartInfo[index].rotation)
                let previousRotation = chartInfo[index].rotation
                let nextRotation = chartInfo[index].propotion * 360
                totalRotation += nextRotation
                chartInfo [index].indexer = CGFloat((CGFloat(nextRotation)/2) + previousRotation)
            }
        
        }
    }
    
    
}


enum Colors : CaseIterable {
    case red, green, blue, yellow, orange
    
    var value: Color {
        switch self {
        case .red: return Color.red
        case .green: return Color.green
        case .blue: return Color.blue
        case .yellow: return Color.yellow
        case .orange: return Color.orange
        }
    }
    
    static var allCases: [Colors] {
        return [.red, .blue, .green, .orange, .yellow]
    }
}







