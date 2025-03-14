
import Testing

@testable import MoneyTracker
import Foundation

struct ExpenseManagerTests {
    
    @Test("Filter expenses by category")
    func testFilterByCategory() async throws {
    
        let expenseManager = ExpenseManager()
      
        let foodExpense = Expense(name: "Lunch", amount: 50.0, category: .food)
        let transportExpense = Expense(name: "Bus", amount: 30.0, category: .transport)
        let entertainmentExpense = Expense(name: "Movie", amount: 100.0, category: .entertainment)
        
       
        let allExpenses = [foodExpense, transportExpense, entertainmentExpense]
        
   
        let foodExpenses = expenseManager.filterExpenseByCategory(expenses: allExpenses, category: .food)
        #expect(foodExpenses.count == 1)
        #expect(foodExpenses.first?.name == "Lunch")
        #expect(foodExpenses.first?.category == .food)
        
     
        let transportExpenses = expenseManager.filterExpenseByCategory(expenses: allExpenses, category: .transport)
        #expect(transportExpenses.count == 1)
        #expect(transportExpenses.first?.name == "Bus")
        #expect(transportExpenses.first?.category == .transport)
        
   
        let allCategoryExpenses = expenseManager.filterExpenseByCategory(expenses: allExpenses, category: .all)
        #expect(allCategoryExpenses.count == 3)
        #expect(allCategoryExpenses.contains(where: { $0.name == "Lunch" }))
        #expect(allCategoryExpenses.contains(where: { $0.name == "Bus" }))
        #expect(allCategoryExpenses.contains(where: { $0.name == "Movie" }))
    }
    
    @Test("Filter expenses by date range")
    func testFilterByDate() async throws {
    
        let expenseManager = ExpenseManager()
        
      
        let calendar = Calendar.current
        
 
        let today = Date()
        let yesterday = calendar.date(byAdding: .day, value: -1, to: today)!
        let twoDaysAgo = calendar.date(byAdding: .day, value: -2, to: today)!
        let threeDaysAgo = calendar.date(byAdding: .day, value: -3, to: today)!
        
        
        let todayExpense = Expense(name: "Coffee", amount: 5.0, category: .food, date: today)
        let yesterdayExpense = Expense(name: "Dinner", amount: 50.0, category: .food, date: yesterday)
        let twoDaysAgoExpense = Expense(name: "Taxi", amount: 20.0, category: .transport, date: twoDaysAgo)
        let threeDaysAgoExpense = Expense(name: "Concert", amount: 80.0, category: .entertainment, date: threeDaysAgo)
        
     
        let allExpenses = [todayExpense, yesterdayExpense, twoDaysAgoExpense, threeDaysAgoExpense]
        
   
        let lastTwoDaysRange = expenseManager.filterExpenseByDate(
            expenses: allExpenses,
            startDate: calendar.date(byAdding: .day, value: -2, to: today)!,
            endDate: calendar.date(byAdding: .day, value: 1, to: today)! // Include today
        )
        
        #expect(lastTwoDaysRange.count == 2)
        #expect(lastTwoDaysRange.contains(where: { $0.name == "Coffee" }))
        #expect(lastTwoDaysRange.contains(where: { $0.name == "Dinner" }))
        #expect(!lastTwoDaysRange.contains(where: { $0.name == "Concert" }))
        
        // Test filtering by date range: only yesterday
        let onlyYesterdayRange = expenseManager.filterExpenseByDate(
            expenses: allExpenses,
            startDate: calendar.date(byAdding: .day, value: -1, to: yesterday)!,
            endDate: today
        )
        
        #expect(onlyYesterdayRange.count == 1)
        #expect(onlyYesterdayRange.first?.name == "Dinner")
    }
    
    @Test("Combined filtering by category and date")
    func testCombinedFiltering() async throws {
        // Set up
        let expenseManager = ExpenseManager()
        
        // Create a calendar for date manipulation
        let calendar = Calendar.current
        
        // Create dates for testing
        let today = Date()
        let yesterday = calendar.date(byAdding: .day, value: -1, to: today)!
        
        // Create test expenses with different dates and categories
        let todayFoodExpense = Expense(name: "Breakfast", amount: 15.0, category: .food, date: today)
        let todayTransportExpense = Expense(name: "Subway", amount: 3.0, category: .transport, date: today)
        let yesterdayFoodExpense = Expense(name: "Lunch", amount: 25.0, category: .food, date: yesterday)
        let yesterdayEntertainmentExpense = Expense(name: "Movie", amount: 15.0, category: .entertainment, date: yesterday)
        
        // Create a test array with all expenses
        let allExpenses = [todayFoodExpense, todayTransportExpense, yesterdayFoodExpense, yesterdayEntertainmentExpense]
        
        // First filter by date (last 2 days)
        let lastTwoDaysExpenses = expenseManager.filterExpenseByDate(
            expenses: allExpenses,
            startDate: calendar.date(byAdding: .day, value: -2, to: today)!,
            endDate: calendar.date(byAdding: .day, value: 1, to: today)! // Include today
        )
        
        // Then filter by food category
        let foodExpensesLastTwoDays = expenseManager.filterExpenseByCategory(
            expenses: lastTwoDaysExpenses,
            category: .food
        )
        
        #expect(foodExpensesLastTwoDays.count == 2)
        #expect(foodExpensesLastTwoDays.contains(where: { $0.name == "Breakfast" }))
        #expect(foodExpensesLastTwoDays.contains(where: { $0.name == "Lunch" }))
        #expect(!foodExpensesLastTwoDays.contains(where: { $0.name == "Subway" }))
        #expect(!foodExpensesLastTwoDays.contains(where: { $0.name == "Movie" }))
    }
}
