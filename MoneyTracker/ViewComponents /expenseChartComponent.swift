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
    @State var isTextVisible: Bool
    
    init(progress: CGFloat, color: Colors, text: String = "", rotation: CGFloat, textRotation: CGFloat = 0.0, isTextVisible: Bool = true) {
        self.progress = progress
        self.color = color
        self.text = text
        self.rotation = rotation
        self.textRotation = textRotation
        self.isTextVisible = isTextVisible
    }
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
            if isTextVisible {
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

        }
    }
}

#Preview {
    //expenseChartComponent(progress: 0.4)
}
