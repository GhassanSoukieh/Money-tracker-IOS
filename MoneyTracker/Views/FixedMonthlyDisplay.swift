//
//  FixedMonthlyDisplay.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-07.
//

import SwiftUI

struct FixedMonthlyDisplay: View {
    @State private var addingElement = false
    let font = FontStyle()
    
    var body: some View {
        VStack{
            Text("Fixed Monthly Payments")
                .font(Font.custom(font.fontStyle, size: 42))
                .multilineTextAlignment(.center)
            
            ListOfExpenses()
            
            Total(total: 2000)
            Spacer()
                .frame(height: 20)
            Button {
                addingElement.toggle()
            } label: {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 50))
            }

            Spacer()
                .frame()
            NavBar()
        }
            .overlay{
                if (addingElement){
                    Color.black.opacity(0.15)
                        .ignoresSafeArea()
                        .onTapGesture {addingElement.toggle()}
                    VStack{
                        ExpenseInput()
                            
                            
                    }
                    .padding()
                    .background()
                    .cornerRadius(15)
                }
                
                
                
            }
        
    }
}

#Preview {
    FixedMonthlyDisplay()
}
