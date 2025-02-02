//
//  ContentView.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI


struct ContentView: View {
    
    @State private var payment = Expense(name: "New Phone", amount: 12400)
    
    
    var body: some View {
        VStack {
            
            var text = payment.getName()
            Text(text)
            
            
            
        
            
            
            
            
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
