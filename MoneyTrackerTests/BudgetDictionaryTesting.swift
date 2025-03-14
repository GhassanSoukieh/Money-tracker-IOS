//
//  BudgetDictionaryTesting.swift
//  MoneyTrackerTests
//
//  Created by Ghaith Alsamrah on 2025-03-14.
//

import Testing
import FirebaseFirestore
@testable import MoneyTracker

struct ExpenseFirestoreTest {
    
    @Test("Test round-trip conversion from Expense to Firestore dictionary and back")
    func testRoundTripConversion() throws {
        // Create a complete expense with all fields populated
        let expenseId = UUID()
        let paidById = UUID()
        let testDate = Date()
        
        let expense = Expense(name: "Test Expense", amount: 75.50, id: expenseId, date: testDate)
        expense.categoryRaw = "food"
        expense.notes = "Test notes"
        
        // Add paid by entry
        let paidBy = PaidBy(name: "John", amount: 75.50, id: paidById)
        expense.paidBy = [paidBy]
        
        // Convert to dictionary and verify key fields
        let dictionary = expense.toFirestoreDictionary()
        #expect(dictionary[ExpenseKeys.id.rawValue] as? String == expenseId.uuidString)
        #expect(dictionary[ExpenseKeys.name.rawValue] as? String == "Test Expense")
        #expect(dictionary[ExpenseKeys.amount.rawValue] as? Double == 75.50)
        #expect(dictionary[ExpenseKeys.categoryRaw.rawValue] as? String == "food")
        
        // Verify timestamp conversion
        let timestamp = dictionary[ExpenseKeys.date.rawValue] as? Timestamp
        #expect(timestamp?.dateValue().timeIntervalSince1970 == testDate.timeIntervalSince1970)
        
        // Verify paidBy array
        let paidByArray = dictionary[ExpenseKeys.paidBy.rawValue] as? [[String: Any]]
        #expect(paidByArray?.count == 1)
        #expect(paidByArray?[0][PaidByKeys.id.rawValue] as? String == paidById.uuidString)
        
        // Convert back to expense
        let convertedExpense = Expense.expenseFromFirestoreDictionary(dictionary)
        #expect(convertedExpense != nil)
        #expect(convertedExpense?.id == expenseId)
        #expect(convertedExpense?.name == "Test Expense")
        #expect(convertedExpense?.amount == 75.50)
        #expect(convertedExpense?.categoryRaw == "food")
        
        // Verify paidBy array was correctly restored
        #expect(convertedExpense?.paidBy.count == 1)
        if let convertedPaidBy = convertedExpense?.paidBy.first {
            #expect(convertedPaidBy.id == paidById)
            #expect(convertedPaidBy.name == "John")
            #expect(convertedPaidBy.amount == 75.50)
        }
    }
    
    @Test("Test handling of optional fields and missing data")
    func testOptionalFieldsAndMissingData() throws {
        // 1. Test minimal expense (only required fields)
        let minimalExpense = Expense(name: "Minimal", amount: 10.0)
        let minimalDict = minimalExpense.toFirestoreDictionary()
        
        let convertedMinimal = Expense.expenseFromFirestoreDictionary(minimalDict)
        #expect(convertedMinimal != nil)
        #expect(convertedMinimal?.name == "Minimal")
        #expect(convertedMinimal?.amount == 10.0)
        #expect(convertedMinimal?.paidBy.isEmpty == true)
        
        // 2. Test incomplete dictionary
        let incompleteDict: [String: Any] = [
            ExpenseKeys.id.rawValue: UUID().uuidString,
            // Missing name
            ExpenseKeys.amount.rawValue: 50.0,
            ExpenseKeys.categoryRaw.rawValue: "food"
        ]
        
        let invalidExpense = Expense.expenseFromFirestoreDictionary(incompleteDict)
        #expect(invalidExpense == nil)
    }
}
