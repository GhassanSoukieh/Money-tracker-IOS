//
//  ExpenseChartView.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-14.
//

import SwiftUI

struct ExpenseChartView: View {
    @Binding var viewModel: SharedBudgetVM
    
    var body: some View {
        ZStack {
            // Gray background circle representing total expense
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 150, height: 150)
            
            ForEach(Array(viewModel.chartInfo.dropFirst().enumerated()), id: \.offset) { (index, chart) in
                let color = Colors.allCases[index%(Colors.allCases.count-1)]
                expenseChartComponent(
                    progress: CGFloat(chart.propotion),
                    color: color,
                    text: chart.category.rawValue,
                    rotation: chart.rotation,
                    textRotation: chart.indexer,
                    isTextVisible: false
                )
            }
            
            // Inner white circle for cleaner look
            Circle()
                .fill(Color.white)
                .frame(width: 80, height: 80)
                
            // Total amount text
            Text("$\(Int(viewModel.monthlyExpensesTotal))")
                .font(.system(size: 16, weight: .bold))
        }
        .padding()
        .frame(width: 150)
        .onAppear {
            viewModel.chartHandler()
        }
    }
}
