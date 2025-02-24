//
//  expenseChartComponent.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-22.
//

import SwiftUI

struct expenseChartComponent: View {
    @State var progress: CGFloat
    @State var color: Colors
    @State var text: String
    @State var rotation: CGFloat
    @State var textRotation: CGFloat
    var body: some View {
        ZStack{
            ZStack{
                Circle()
                    .trim(from: 0.0, to: CGFloat(min(self.progress, 1.0)))
                    .stroke(style: StrokeStyle(lineWidth: 50))
                    .foregroundColor(Color(color.value))
                    .rotationEffect(Angle(degrees: 270.0))
                    .rotationEffect(Angle(degrees: rotation))
            }
            
            ZStack{
                VStack{
                    Text(text)
                        .rotationEffect(Angle(degrees: -textRotation))
                    
                    Rectangle()
                        .frame(width: 1, height: 30)
                        .foregroundColor(.black)
                    Spacer()
                        .frame(height: 250)
                }
            }
            .rotationEffect(Angle(degrees: textRotation))
        }
        /*
        .onAppear{
            switch rotation {
            case ..<90.0:
                textRotation = 30
            case 90..<180:
                textRotation = 120
            case 180..<270:
                textRotation = 210
            default:
                textRotation = 300
            }
        }
         */
        
    }
}

#Preview {
    //expenseChartComponent(progress: 0.4)
}
