//
//  ProgressionBar.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-08.
//

import SwiftUI

struct ProgressionBar: View {
    @Binding var progression: Double
    @Binding var restOfBudget: Double
    @Binding var currency: String
    var body: some View {
        GeometryReader {geometry in
            ZStack(alignment: .leading){
                Rectangle()
                    .frame(height: 30)
                    .cornerRadius(30)
                    .padding()
                    .foregroundColor(.gray)
                    .overlay{
                        HStack{
                            Spacer()
                                .frame(width: geometry.size.width * CGFloat(progression) * 0.9)
                        }.padding(2)
                    }
            }
            
            Rectangle()
                .frame(width: geometry.size.width*0.92*CGFloat(progression), height: 30)
                .cornerRadius(30)
                .padding()
                .foregroundColor(.blue)
            
            Text("\(Int(restOfBudget)) \(currency)").zIndex(2)
                .foregroundColor(.white)
                .font(.system(size: 14))
                .padding(.trailing, 5)
                .position(x: geometry.size.width / 2, y: 30)
        }
    }
}

#Preview {
    //ProgressionBar()
}
