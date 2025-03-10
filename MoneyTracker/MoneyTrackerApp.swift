//
//  MoneyTrackerApp.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI
import SwiftData

@main
struct MoneyTrackerApp: App {
    
    let modelContainer: ModelContainer = {
        do{
            return try ModelContainer(for: Budget.self, Expense.self, User.self, OtherUser.self, PaidBy.self)
        }catch{
            print("SwiftData error details: \(error)")
            print("Underlying error: \((error as NSError).userInfo)")
            fatalError("Failed to create model container: \(error)")
        }
    }()
    
    init(){
        //Container.initialize()
        Container.initialize(container: modelContainer)
    }
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
   
    
    var body: some Scene {
        WindowGroup {
            ContentView().task{
                await askForPermission()
            }
            .modelContainer(modelContainer)
        }
        
    }
}


// Not the best place to place a function, will change later ma boi !! 
func askForPermission() async{
    let center = UNUserNotificationCenter.current()
    do {
        try await center.requestAuthorization(options: [.alert, .sound, .badge])
    } catch {
        print("You got no permission you little boy!")
    }
}
