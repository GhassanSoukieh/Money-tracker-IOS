
import Testing
@testable import MoneyTracker
import Foundation




@Test func testTodayAndWeekDateRanges() async throws {
    let calendar = Calendar.current
    let now = Date()
    
    let todayRange = TimeFilters.today.dateRange()
    let todayStart = calendar.startOfDay(for: now)
    #expect(calendar.isDate(todayRange.start, inSameDayAs: todayStart))
    #expect(todayRange.end.timeIntervalSince(now) < 1.0)
    
    let thisWeekRange = TimeFilters.thisWeek.dateRange()
    let weekStart = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: now))!
    #expect(calendar.isDate(thisWeekRange.start, inSameDayAs: weekStart))
    #expect(thisWeekRange.end.timeIntervalSince(now) < 1.0)
}

@Test func testMonthAndQuarterDateRanges() async throws {
    let calendar = Calendar.current
    let now = Date()
    
    let thisMonthRange = TimeFilters.thisMonth.dateRange()
    let monthStart = calendar.date(from: calendar.dateComponents([.year, .month], from: now))!
    #expect(calendar.isDate(thisMonthRange.start, inSameDayAs: monthStart))
    #expect(thisMonthRange.end.timeIntervalSince(now) < 1.0)
    
    let threeMonthsRange = TimeFilters.lastThreeMonths.dateRange()
    let threeMonthsAgo = calendar.date(byAdding: .month, value: -3, to: now)!
    #expect(threeMonthsRange.end.timeIntervalSince(now) < 1.0)
}
