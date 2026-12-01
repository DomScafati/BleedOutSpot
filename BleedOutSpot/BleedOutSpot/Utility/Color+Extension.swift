//
//  Color+Extension.swift
//  BleedOutSpot
//
//  Created by Dom S on 12/1/26.
//

import SwiftUI
import ModelPaints

extension Color {
    // Warm near-blacks from the mockup that ModelPaints doesn't include
    static let feedBackground = Color.hexStringToColor(hex: "13100F")
    static let cardBackground = Color.hexStringToColor(hex: "1E1917")
    static let barBackground = Color.hexStringToColor(hex: "0F0D0C")
    
    // Parchment and map colors from the mockup that ModelPaints doesn't include
    static let parchment = Color.hexStringToColor(hex: "E3D7B4")
    static let ink = Color.hexStringToColor(hex: "2A1D12")
    static let fadedInk = Color.hexStringToColor(hex: "514026")
    static let mapLand = Color.hexStringToColor(hex: "D9CA9F")
    static let mapRoad = Color.hexStringToColor(hex: "846B3A")
    static let mapWater = Color.hexStringToColor(hex: "A2AFA6")
    static let mapForest = Color.hexStringToColor(hex: "7F8A5A")
    static let pinOutline = Color.hexStringToColor(hex: "451010")
}

