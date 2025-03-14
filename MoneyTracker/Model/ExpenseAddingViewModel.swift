//
//  ExpenseAddingViewModel.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-01.
//

import Foundation


@Observable
class ExpenseAddingViewModel{
    var expense: Expense?
    var name = ""
    var amount = 0.0000
    var selectedDate = Date()
    var category = Categories.other
    var validation = false
    
    
    init(expense: Expense?){
        if (expense != nil){
            self.name = expense!.name
            self.amount = expense!.amount
            self.selectedDate = expense!.date
            self.category = Categories.categoryFromString(from: expense!.categoryRaw)
            self.expense = expense
            
        }
    }
    
    func addExpense() {
            if name.isEmpty || amount <= 1 {
                validation = true
            } else {

                if (expense != nil){
                    if expense?.category == .income {
                        expense?.amount = -(expense?.amount ?? 0)
                    }
                    self.expense?.name = name
                    self.expense?.amount = amount
                    self.expense?.date = selectedDate
                    self.expense?.categoryRaw = category.rawValue
                    DataHandlar.expenseHandlar.addItem(item: self.expense!)
                }else{
                    let newExpense = Expense(name: self.name, amount: self._amount, category: self.category)
                    newExpense.setBudget(budget: CurrentBudget.currentBudget!)
                    CurrentBudget.currentBudget?.expensesList.append(newExpense)  // ?????
                    if newExpense.category == .income {
                        newExpense.amount = -newExpense.amount
                    }
                    print ("expense belong to :" , newExpense.budget?.budgetName)
                    DataHandlar.expenseHandlar.addItem(item: newExpense)
                    //DataHandlar.expenseHandlar.addItem(item: newExpense)
                    //Container.insertItem(item: newExpense)

                    //newExpense.addToSwiftData()
                    if UserManager.shared.user.isLoggedIn{
                        newExpense.addToFirebase()
                    }
                }
                resetFields()
            }
        }
        
        private func resetFields() {
            name = ""
            amount = 0.0000
            selectedDate = Date()
            category = .other
        }
    
}

