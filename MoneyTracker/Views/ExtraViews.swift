//
//  ExtraViews.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-19.
//
import SwiftUI

struct ExtraViews: View {
    let font = FontStyle() // Assuming FontStyle is defined elsewhere
    let budget : Budget

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) { // Add spacing between elements
                Text("Extra Views")
                  .font(Font.custom(font.fontStyle, size: 42))
                  .fontWeight(.bold) // Make the title bolder
                  .padding(.top, 20) // Add padding to the top

                List {
                    
                    
                    NavigationLink(destination: Text("Budgets List")) {
                        Label("Budgets List", systemImage: "list.bullet.rectangle.fill")
                    }
                    .padding(.vertical, 20)

                    NavigationLink(destination: Text("Currency Exchange")) {
                        Label("Currency Exchange", systemImage: "dollarsign.circle.fill")
                        
                    }
                    .padding(.vertical, 20)

                    NavigationLink(destination: Text("Expenses Details")) {
                        Label("Expenses Details", systemImage: "ellipsis.circle.fill")
                    }
                    .padding(.vertical, 20)
                    
                    NavigationLink(destination: Text("Edit monthy expenses")) {
                        Label("Edit monthy expenses", systemImage: "pencil.circle")
                    }
                    .padding(.vertical, 20)
                    
                    
                    
                }
              .listStyle(.insetGrouped)
              .padding(.horizontal)

                Spacer()

                NavBar(budget: budget)
            }
          .navigationBarBackButtonHidden(true)
          .frame(maxWidth:.infinity, maxHeight:.infinity) // Fill the screen
          .background(Color(uiColor:.systemGray6)) // Subtle background color
        }
    }
}


#Preview {
    let budgetSample = Budget (
        budgetName : "sample",
        monthlyIncome : 10000,
        currency : Currency.Dollar
    )
    
    ExtraViews(budget: budgetSample)
}
