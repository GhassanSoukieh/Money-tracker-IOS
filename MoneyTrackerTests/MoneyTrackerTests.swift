//
//  MoneyTrackerTests.swift
//  MoneyTrackerTests
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import Testing
import SwiftData
@testable import MoneyTracker

struct MoneyTrackerTests {
    
    

    @Test func example() async throws {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Budget.self, configurations: config)
        let dataBaseManager = await DatabaseManager<Budget>(model: container.mainContext)
        
    }

}
