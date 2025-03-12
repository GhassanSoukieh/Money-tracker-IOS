//
//  BudgetInvitations.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-08.
//

import SwiftUI
struct BudgetInvitations: View {
    @State private var viewModel = BudgetInvVM()
    @Binding var isDismissed: Bool
    
    init() {
        self._isDismissed = Binding(
            get: { User.currentUser().handledInvites },
            set: { User.currentUser().handledInvites = $0 })
    }
    
    var body: some View {
        VStack {
            if viewModel.budgets.isEmpty {
                Text("Loading invitations...")
                    .padding()
            } else {
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(viewModel.budgets, id: \.self) { budget in
                            HStack {
                                Text(budget.budgetName)
                                Spacer()
                                Button(action: {
                                    viewModel.acceptInvite(budget: budget)
                                }) {
                                    Text("Accept invitation")
                                        .padding(.horizontal, 30)
                                        .padding(.vertical, 10)
                                        .background(Color.blue)
                                        .foregroundColor(.white)
                                        .cornerRadius(10)
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    .padding(.vertical)
                }
            }
            
            HStack {
                Spacer()
                Button(action: {
                    viewModel.dismiss()
                    isDismissed.toggle()
                }) {
                    Text("Dismiss")
                        .padding(.horizontal, 30)
                        .padding(.vertical, 10)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
            .padding()
        }
    }
}
