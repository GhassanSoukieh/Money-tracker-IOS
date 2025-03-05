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
        let mockBudgets = [
            Budget(budgetName: "Personal Budget", monthlyIncome: 5000.0, currency: .Dollar),
            Budget(budgetName: "Family Budget", monthlyIncome: 8000.0, currency: .Euro),
            Budget(budgetName: "Student Budget", monthlyIncome: 1500.0, currency: .SwedishKrona),
            Budget(budgetName: "Travel Budget", monthlyIncome: 3000.0, currency: .Pound)
        ]
        mockBudgets.forEach{budget in
            budget.addToSwiftData()
        }
        //let descriptor = FetchDescriptor<Budget>()
        //let budgets = try Container.modelContext.fetch(descriptor)
        let budgets: [Budget] = Container.fetchItems()
        budgets.forEach{budget in
            print(budget)
            budget.addToFirebase()
        }
    }

}






