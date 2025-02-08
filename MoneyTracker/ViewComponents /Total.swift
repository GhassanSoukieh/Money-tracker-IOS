//
//  Total.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-06.
//

import SwiftUI

struct Total: View {
    @Binding var total : Float
    var body: some View {
        VStack{
            Text ("Total")
            Spacer()
                .frame(height: 10)
            Text(String (format: "%.0f", total) + " $")
                .font(.system(size: 50))
        }
        
            .padding()
            .background(Color.gray.opacity(0.2))
            .cornerRadius(20)
            
            
    }
}

#Preview {
    //Total(total: 2000.00)
}
