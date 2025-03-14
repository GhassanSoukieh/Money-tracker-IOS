import Foundation
import SwiftUI

@Observable
class ExpenseDetailsViewModel {
    var expense: Expense
    var sliderValue: Double = 0.0
    var remainingAmount: Double = 0.0
    
    init(expense: Expense) {
        self.expense = expense
        calculateRemainingAmount()
    }
    
    func calculateRemainingAmount() {
        // Calculate total amount paid so far
        let paidTotal = expense.paidBy.reduce(0) { $0 + $1.amount }
        
        // Calculate remaining unpaid amount
        remainingAmount = max(0, expense.amount - paidTotal)
        
        // Set slider default value to remaining amount
        sliderValue = remainingAmount
    }
    
    // Function to save payment
    func savePayment() {
        // Create new payment with a default name and the slider value
        let newPayment = PaidBy(name: UserManager.shared.user.userName, amount: sliderValue)
        
        // Add to expense's paidBy array
        expense.paidBy.append(newPayment)
        
        // Recalculate
        calculateRemainingAmount()
    }
    
    // Format currency for display
    func formatCurrency(_ amount: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"
        
        return formatter.string(from: NSNumber(value: amount)) ?? "$\(String(format: "%.2f", amount))"
    }
    
    // Check if expense is fully paid
    var isFullyPaid: Bool {
        return remainingAmount <= 0
    }
}
