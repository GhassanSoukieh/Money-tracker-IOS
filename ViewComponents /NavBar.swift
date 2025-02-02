//
//  NavBar.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI

struct NavBar: View {
    var body: some View {
        
        
        
        NavigationStack{
            HStack{
                Text("Budget")
                    .font(Font.custom("Abel", size: 20))
                    .padding(.horizontal, 10)
                    .padding()
                
                
                
                Text("Expenses")
                    .font(Font.custom("Abel", size: 20))
                    .padding(.horizontal, 10)
                    .padding()
                
                Text("Details")
                    .font(Font.custom("Abel", size: 20))
                    .padding(.horizontal, 10)
                    .padding()
            }
            
            .background(Color.gray.opacity(0.2))
            .cornerRadius(20)
            .padding()
        }
    }
}

#Preview {
    NavBar()
}
