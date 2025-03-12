//
//  Budget.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-13.
//

import Foundation
import SwiftData

@Model

final class Budget : Identifiable {
    @Attribute(.unique) var id: UUID
    var budgetName:String
    var monthlyIncome : Double
    var currencyString: String
    var fixedMonthlyExpenses: Double
    
    @Relationship(deleteRule: .cascade)
    var expensesList: [Expense] = []

    var isShared: Bool

    @Relationship(deleteRule: .cascade)
    var otherUsers: [OtherUser] = []
    
    @Relationship(inverse: \User.budgets)
    var user: User?
    

    init(budgetName: String, monthlyIncome: Double, currency: Currency, id: UUID = UUID(), isShared: Bool = false) {
        self.budgetName = budgetName
        self.monthlyIncome = monthlyIncome
        self.currencyString = currency.rawValue
        self.fixedMonthlyExpenses = 0


        self.id = id
        self.isShared = isShared
    }
    
    init() {
        self.budgetName = ""
        self.monthlyIncome = 0
        self.currencyString = ""
        self.fixedMonthlyExpenses = 0


        self.id = UUID()
        self.isShared = false
    }
    
    func setMonthlyExpenses(fixedMonthlyExpenses: Double) {
        self.fixedMonthlyExpenses = fixedMonthlyExpenses
    }
    
    
}

enum BudgetKeys: String {
    case id
    case budgetName
    case monthlyIncome
    case currencyString
    case fixedMonthlyExpenses
    case isShared
    case userId
    case otherUsers
    
    static func asKeys() -> [BudgetKeys] {
        return [.id, .budgetName, .monthlyIncome, .currencyString, .fixedMonthlyExpenses, .isShared, .userId, .otherUsers]
    }
}



extension Budget {
    func toFirestoreDictionary() -> [String: Any] {
        var dictionary: [String: Any] = [
            BudgetKeys.id.rawValue: id.uuidString,
            BudgetKeys.budgetName.rawValue: budgetName,
            BudgetKeys.monthlyIncome.rawValue: monthlyIncome,
            BudgetKeys.currencyString.rawValue: currencyString,
            BudgetKeys.fixedMonthlyExpenses.rawValue: fixedMonthlyExpenses,
            BudgetKeys.isShared.rawValue: isShared
        ]
        
        // Add user ID if available
        if let userId = user?.id.uuidString {
            dictionary[BudgetKeys.userId.rawValue] = userId
        }
        
        // Convert other users to array of IDs if needed
        if !otherUsers.isEmpty {
            dictionary[BudgetKeys.otherUsers.rawValue] = otherUsers.map { $0.id.uuidString }
        }
        
        return dictionary
    }
    
    static func fromFirestoreDictionary(_ data: [String: Any]) -> Budget? {
        guard let idString = data[BudgetKeys.id.rawValue] as? String,
              let id = UUID(uuidString: idString),
              let budgetName = data[BudgetKeys.budgetName.rawValue] as? String,
              let monthlyIncome = data[BudgetKeys.monthlyIncome.rawValue] as? Double,
              let currencyString = data[BudgetKeys.currencyString.rawValue] as? String else {
            print("Couldn't convert data to Budget from firebase")
            return nil
        }
        
        // Create currency from string
        guard let currency = Currency(rawValue: currencyString) else {
            print("Couldn't convert currency")
            return nil
        }
        
        let budget = Budget(budgetName: budgetName, monthlyIncome: monthlyIncome, currency: currency, id: id)
        
        // Set optional properties if available
        if let fixedExpenses = data[BudgetKeys.fixedMonthlyExpenses.rawValue] as? Double {
            budget.fixedMonthlyExpenses = fixedExpenses
        }
        
        if let isShared = data[BudgetKeys.isShared.rawValue] as? Bool {
            budget.isShared = isShared
        }
        
        
        return budget
    }
}
