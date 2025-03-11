//
//  BudgetInvitations.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-08.
//

import SwiftUI

struct BudgetInvitations: View {
    @State var viewModel = BudgetInvVM()
    @Binding var isDismissed: Bool
    
    init() {
        self._isDismissed = Binding(
            get: { User.currentUser().handledInvites },
            set: { User.currentUser().handledInvites = $0 })
    }
    var body: some View {
        
        
        ForEach(viewModel.budgets, id: \.self) {budget in
            HStack{
                Text(budget.budgetName)
                Spacer()
                Text("Accept invitation")
                    .padding(.horizontal , 30)
                    .padding(.vertical , 10)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .onTapGesture {
                        viewModel.acceptInvite(budget: budget)
                    }
            }
        }
        HStack{
            Spacer()
            Text("Dismiss")
                .padding(.horizontal , 30)
                .padding(.vertical , 10)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                .onTapGesture {
                    viewModel.dismiss()
                    isDismissed.toggle()
                }
        }
    }
}

#Preview {
    //BudgetInvitations()
}
