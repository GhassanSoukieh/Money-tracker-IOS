//
//  TimeFilters.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-21.
//

import Foundation


enum TimeFilters: String {
    case today = "Today"
    case thisWeek = "This Week"
    case thisMonth = "This Month"
    case lastThreeMonths = "Last Three Months"
    case lastHalfYear = "Last Half Year"
    case lastYear = "Last Year"
    
    
    func dateRange() -> (start: Date, end: Date) {
        let calendar = Calendar.current
        let now = Date()
        
        switch self {
        case .today:
            let start = calendar.startOfDay(for: now)
            return (start, now)
            
        case .thisWeek:
            let start = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: now))!
            return (start, now)
            
        case .thisMonth:
            let start = calendar.date(from: calendar.dateComponents([.year, .month], from: now))!
            return (start, now)
            
        case .lastThreeMonths:
            let start = calendar.date(byAdding: .month, value: -3, to: now)!
            return (start, now)
            
        case .lastHalfYear:
            let start = calendar.date(byAdding: .month, value: -6, to: now)!
            return (start, now)
            
        case .lastYear:
            let start = calendar.date(byAdding: .year, value: -1, to: now)!
            return (start, now)
        }
    }
}
