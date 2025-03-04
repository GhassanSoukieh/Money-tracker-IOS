//
//  AppDelegate.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-02.
//

import Foundation
import FirebaseCore
import SwiftUI
class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        FirebaseApp.configure()
        
        return true
    }
}
