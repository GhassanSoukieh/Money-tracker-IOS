//
//  Expense.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import Foundation

class Expense: Identifiable {
    var id: UUID = UUID()
    private var name: String
    private var amount: Double
    private var data : Date = Date()
    private var catrgories = Categories.other
    
    
    
    
    
    init(name: String, amount: Double) {
        self.name = name
        self.amount = amount
    }
    
    func getName() -> String {
        return name
    }
    
    func getAmount() -> Double {
        return self.amount
    }
    
    func getData() -> Date {
        return self.data
    }
    
    func getCatrgories() -> Categories {
        return self.catrgories
    }
    
    func setName(_ name: String) {
        self.name = name
    }
    
    func setCatrgories(_ catrgories: Categories) {
        self.catrgories = catrgories
    }
    
    func setAmount(_ amount: Double) {
        self.amount = amount
    }
    
    func setData(_ data: Date) {
        self.data = data
    }
    

    
    
   
}

enum Categories : String , CaseIterable , Identifiable {
    
    case food = "Food"
    case transport = "Transport"
    case entertainment = "Entertainment"
    case clothing = "Clothing"
    case other = "Other"
    var id: String { self.rawValue }
}





