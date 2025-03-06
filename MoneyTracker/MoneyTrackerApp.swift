//
//  MoneyTrackerApp.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI
@main
struct MoneyTrackerApp: App {
    
    init(){
        Container.initialize()
    }
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
   
    
    var body: some Scene {
        WindowGroup {
            ContentView().task{
                await askForPermission()
            }
                .modelContainer(for: [Expense.self, Budget.self])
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
