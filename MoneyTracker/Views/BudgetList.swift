//
//  BudgetList.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-26.
//

import SwiftUI
import SwiftData

struct BudgetList: View {
    var body: some View {
        NavigationStack{
            ForEach(DataHandlar.budgetHandlar.allItems, id: \.self){ budget in
                NavigationLink(destination: BudgetCreator(budget: budget)){
                    Text(budget.budgetName)
                }
            }
        }
        
    }
}

#Preview {
    BudgetList()
}
