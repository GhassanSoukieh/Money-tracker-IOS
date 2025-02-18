//
//  MoneyTrackerApp.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI

@main
struct MoneyTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: [Expense.self , Budget.self])
        }
    }
}
