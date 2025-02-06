//
//  TestView.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-06.
//

import SwiftUI
import SwiftData






struct TestView: View {
    
    // This model allows the connection between the database and the viewModel.
    @Environment(\.modelContext) private var modelContext
    
    
    
    var body: some View {
        ExpenseInput()
    }
}

#Preview {
    TestView()
}
