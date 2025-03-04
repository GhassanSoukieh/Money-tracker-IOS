//
//  MoneyTrackerTests.swift
//  MoneyTrackerTests
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import Testing
import SwiftData
import Firebase
@testable import MoneyTracker

struct MoneyTrackerTests {

    /*
    let dummyExpenses: [Expense] = [
        Expense(name: "Lunch at Restaurant", amount: 45.00, category: .food),
        Expense(name: "Bus Ticket", amount: 3.50, category: .transport),
        Expense(name: "Movie Night", amount: 12.99, category: .entertainment),
        Expense(name: "New Jacket", amount: 80.00, category: .clothing),
        Expense(name: "Spotify Subscription", amount: 9.99, category: .monthly),
        Expense(name: "Groceries", amount: 120.75, category: .food),
        Expense(name: "Train Pass", amount: 50.00, category: .transport),
        Expense(name: "Concert Ticket", amount: 55.00, category: .entertainment),
        Expense(name: "Winter Coat", amount: 150.00, category: .clothing),
        Expense(name: "Phone Bill", amount: 40.00, category: .monthly),
        Expense(name: "Random Gift", amount: 25.00, category: .other)
    ]
    
    @Test("Testing inserting expensses, deleting expensses")
    func example() async throws {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Expense.self, configurations: config)
        let dataBaseManager = await DatabaseManager<Expense>(model: container.mainContext)
        dummyExpenses.forEach{expense in
            dataBaseManager.addItem(item: expense)
        }
        dataBaseManager.fetchAllItems()
        #expect(dataBaseManager.allItems.count == 11)
    }
     */
    
    
    @Test("Testing the container ")
    
    func initContainer () async throws {
        await Container.initialize()
        //Container.modelContext.insert(Budget(budgetName: "Test", monthlyIncome: 20000, currency: .Dollar))
        let descriptor = FetchDescriptor<Budget>()
        let budgets = try Container.modelContext.fetch(descriptor)
        budgets.forEach{budget in
            Container.deleteItem(item: budget)
        }
        
        //#expect(!budgets.isEmpty)
        print(budgets.count)
        //#expect(budgets.first?.budgetName == "Test")
         
    }
    
}

 

struct FetchTesting{
    @Test("Testing to fetch data")
    func fetchData() async throws {
        let currencyFetcher = CurrencyFetcher(ratingFrom: "SEK")
        try? await currencyFetcher.fetchRates()
        print(currencyFetcher.currencyRates)
        #expect(currencyFetcher.currencyRates.count > 0)
    }


}


struct FirebaseTesting {

    @Test("Testing to handle data from the Firebase")
    func firebaseFirestore () async throws {
        await Container.initialize()
        let descriptor = FetchDescriptor<Budget>()
        let budgets = try Container.modelContext.fetch(descriptor)
        budgets.forEach{budget in
            budget.addToFirebase()
        }
    }

}






