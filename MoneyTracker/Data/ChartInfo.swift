//
//  ChartInfo.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-23.
//

import Foundation



struct ChartInfo: Identifiable {
    var id: UUID = UUID()
    var category: Categories
    var count: Float
    var propotion: Float
    var rotation: CGFloat
    var indexer: CGFloat
}
