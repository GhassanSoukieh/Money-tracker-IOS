//
//  Container.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-28.
//

import Foundation
import SwiftData

class Container {
    
    /*static let modelContainer: ModelContainer = {
        do{
            return try ModelContainer(for: Budget.self, Expense.self, User.self, OtherUser.self, PaidBy.self)
        }catch{
            print("SwiftData error details: \(error)")
            print("Underlying error: \((error as NSError).userInfo)")
            fatalError("Failed to create model container: \(error)")
        }
    }()*/
    
    static var modelContext: ModelContext!
    
    /*static func initialize(){
        Container.modelContext = Container.modelContainer.mainContext
    }*/
    
    static func initialize(container: ModelContainer){
        Container.modelContext = ModelContext(container)
        //Container.modelContext = Container.modelContainer.mainContext
    }
    
    static func insertItem <T: PersistentModel>(item: T) {
        print("I am being called HELLLLLLOOOOO")
        if (Container.modelContext == nil){
            print("Model context is nil!!!")
        }
        print(Container.modelContext.container)
        //Container.modelContext.insert(item)
        try? Container.modelContext.save()
    }
    
    static func deleteItem <T: PersistentModel> (item: T) {
        Container.modelContext.delete(item)
        try? Container.modelContext.save()
    }
    
    static func fetchItems <T: PersistentModel> () -> [T] {
        let descriptor = FetchDescriptor<T>()
        do {
            return try Container.modelContext.fetch(descriptor)
        }catch{
            print("Unable to fetch items: \(error)")
        }
        return []
    }
    
    
}


extension Budget {
    func addToSwiftData() {
        Container.insertItem(item: self)
    }
    
    func deleteFromSwiftData() {
        Container.deleteItem(item: self)
    }
}

extension Expense {
    func addToSwiftData() {
        /*
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            //User.shared.addToFirebase()
            Container.insertItem(item: self)
        }
         */
        Container.insertItem(item: self)
        //DataHandlar.expenseHandlar.addItem(item: self)
    }
    
    func deleteFromSwiftData() {
        Container.deleteItem(item: self)
    }
}

extension User {
    func addToSwiftData() {
        Container.insertItem(item: self)
    }
    
    func deleteFromSwiftData() {
        Container.deleteItem(item: self)
    }
}
