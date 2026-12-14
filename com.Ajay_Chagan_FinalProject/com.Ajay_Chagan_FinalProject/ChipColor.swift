//
//  ChipColor.swift
//  com.Ajay_Chagan_FinalProject
//
//  Created by cisstudent on 12/10/26.
//


import SwiftUI

enum ChipColor: CaseIterable {
    case red, blue, yellow, green
    
    // Maps the enum to an actual SwiftUI Color
    var color: Color {
        switch self {
        case .red: return .red
        case .blue: return .blue
        case .yellow: return .yellow
        case .green: return .green
        }
    }
    
    // Determines which player owns this color
    var owner: Player {
        switch self {
        case .red, .yellow: return .human
        case .blue, .green: return .cpu
        }
    }
}

enum Player: String {
    case human = "Your Turn"
    case cpu = "CPU Thinking..."
}

struct Slot: Identifiable {
    let id = UUID()
    let row: Int
    let col: Int
    var chip: ChipColor? = nil
}