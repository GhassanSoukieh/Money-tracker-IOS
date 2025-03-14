//
//  ExpenseAddingViewModel.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-01.
//

import Foundation


@Observable
class ExpenseAddingViewModel {
    var expense: Expense?
    var name = ""
    var amount = 0.0000
    var selectedDate = Date()
    var category = Categories.other
    var validation = false
    
    init(expense: Expense?) {
        if (expense != nil) {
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
            if (expense != nil) {
                if expense?.category == .income {
                    expense?.amount = -(expense?.amount ?? 0)
                }
                self.expense?.name = name
                self.expense?.amount = amount
                self.expense?.date = selectedDate
                self.expense?.categoryRaw = category.rawValue
                
                // Ensure budget relationship is maintained
                guard let currentBudget = CurrentBudget.currentBudget, self.expense?.budget == nil else {
                    return
                }

                
                DataHandlar.expenseHandlar.addItem(item: self.expense!)
                
                // Update Firebase if logged in
                if UserManager.shared.user.isLoggedIn {
                    self.expense?.updateToFirebase()
                }
            } else {
                let newExpense = Expense(name: self.name, amount: self.amount, category: self.category)
                
                // Ensure the current budget is not nil
                guard let currentBudget = CurrentBudget.currentBudget else {
                    print("Error: Current budget is nil")
                    return
                }
                currentBudget.user = UserManager.shared.user
                // Set bidirectional relationship
                newExpense.setBudget(budget: CurrentBudget.currentBudget!)
                CurrentBudget.currentBudget!.expensesList.append(newExpense)
                
                // Ensure the budget-user relationship is maintained
                if currentBudget.user == nil {
                    currentBudget.user = UserManager.shared.user
                }
                
                if newExpense.category == .income {
                    newExpense.amount = -newExpense.amount
                }
                
                print("Expense belongs to: ", newExpense.budget?.budgetName ?? "None")
                print("Budget belongs to: ", newExpense.budget?.user?.userName ?? "No user")
                
                // Save all relationships to the database
                DataHandlar.expenseHandlar.addItem(item: newExpense)
                DataHandlar.budgetHandlar.addItem(item: CurrentBudget.currentBudget!)
                
                // Update Firebase if logged in
                if UserManager.shared.user.isLoggedIn {
                    newExpense.addToFirebase()
                    currentBudget.updateToFirebase()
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
