//
//  Expense.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import Foundation
import SwiftData
import FirebaseCore

@Model
final class Expense: Identifiable {
    @Attribute(.unique) var id: UUID
    var name: String
    var amount: Double
    var date: Date
    var categoryRaw: String
    
    
    
    @Relationship(inverse: \Budget.expensesList)  // Establishes the inverse relationship
    var budget: Budget?
    
    @Relationship(deleteRule: .cascade)
    var paidBy: [PaidBy] = []
    
    
    var category: Categories {
        get { Categories(rawValue: categoryRaw) ?? .other }
        set { categoryRaw = newValue.rawValue }
    }
    
    
    var notes: String = ""

    init(name: String, amount: Double, category: Categories = .other, id: UUID = UUID(), date: Date = Date()) {
        self.name = name
        self.amount = amount
        self.categoryRaw = category.rawValue
        self.id = id
        self.date = date
    }
    
    func setBudget(budget : Budget){
        self.budget = budget
    }
    
    
}



@Model
final class PaidBy {
    @Attribute(.unique) var id: UUID
    var name: String
    var amount: Double

    init(name: String, amount: Double, id: UUID = UUID()) {
        self.name = name
        self.amount = amount
        self.id = id
    }
}


enum ExpenseKeys: String {
    case id
    case name
    case amount
    case date
    case categoryRaw
    case budgetId
    case paidBy
    case notes
    
    static func asKeys() -> [ExpenseKeys] {
        return [.id, .name, .amount, .date, .categoryRaw, .budgetId, .paidBy, .notes]
    }
}

enum PaidByKeys: String {
    case id
    case name
    case amount
    
    static func asKeys() -> [PaidByKeys] {
        return [.id, .name, .amount]
    }
}



extension Expense {
    func toFirestoreDictionary() -> [String: Any] {
        var dictionary: [String: Any] = [
            ExpenseKeys.id.rawValue: id.uuidString,
            ExpenseKeys.name.rawValue: name,
            ExpenseKeys.amount.rawValue: amount,
            ExpenseKeys.date.rawValue: Timestamp(date: date),
            ExpenseKeys.categoryRaw.rawValue: categoryRaw,
            ExpenseKeys.notes.rawValue: notes
        ]
        
        if let budgetId = budget?.id.uuidString {
            dictionary[ExpenseKeys.budgetId.rawValue] = budgetId
        }
        

        if !paidBy.isEmpty {
            dictionary[ExpenseKeys.paidBy.rawValue] = paidBy.map { paidBy -> [String: Any] in
                return [
                    PaidByKeys.id.rawValue: paidBy.id.uuidString,
                    PaidByKeys.name.rawValue: paidBy.name,
                    PaidByKeys.amount.rawValue: paidBy.amount
                ]
            }
        }
        
        return dictionary
    }
    
    static func expenseFromFirestoreDictionary(_ data: [String: Any]) -> Expense? {
        guard let idString = data[ExpenseKeys.id.rawValue] as? String,
              let id = UUID(uuidString: idString),
              let name = data[ExpenseKeys.name.rawValue] as? String,
              let amount = data[ExpenseKeys.amount.rawValue] as? Double,
              let categoryRaw = data[ExpenseKeys.categoryRaw.rawValue] as? String else {
            return nil
        }
        

        let date: Date
        if let dateTimestamp = data[ExpenseKeys.date.rawValue] as? Timestamp {
            date = dateTimestamp.dateValue()
        } else if let dateTimestamp = data[ExpenseKeys.date.rawValue] as? Date {
            date = dateTimestamp
        } else {
            return nil
        }
        
        let expense = Expense(name: name, amount: amount, id: id, date: date)
        expense.categoryRaw = categoryRaw
        
        if let notes = data[ExpenseKeys.notes.rawValue] as? String {
            expense.notes = notes
        }
        

        if let paidByArray = data[ExpenseKeys.paidBy.rawValue] as? [[String: Any]] {
            expense.paidBy = paidByArray.compactMap { paidByData -> PaidBy? in
                guard let idString = paidByData[PaidByKeys.id.rawValue] as? String,
                      let id = UUID(uuidString: idString),
                      let name = paidByData[PaidByKeys.name.rawValue] as? String,
                      let amount = paidByData[PaidByKeys.amount.rawValue] as? Double else {
                    return nil
                }
                
                return PaidBy(name: name, amount: amount, id: id)
            }
        }
        
        return expense
    }
}

