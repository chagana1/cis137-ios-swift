//
//  ContentView 2.swift
//  com.Ajay_Chagan_FinalProject
//
//  Created by cisstudent on 12/10/26.
//


import SwiftUI

struct ContentView: View {
    // Initialize the ViewModel
    @State private var viewModel = Connect4ViewModel()
    
    var body: some View {
        VStack(spacing: 24) {
            
            // Header & Color Legend
            VStack(spacing: 8) {
                Text("Rainbow Connect 3")
                    .font(.largeTitle.bold())
                
                HStack(spacing: 20) {
                    LegendBadge(title: "You", colors: [.red, .yellow])
                    LegendBadge(title: "CPU", colors: [.blue, .green])
                }
            }
            
            // Status Banner
            HStack {
                if let winner = viewModel.winnerMessage {
                    Text(winner)
                        .font(.title2.bold())
                        .foregroundStyle(.primary)
                } else {
                    Text(viewModel.currentChip.owner.rawValue)
                        .font(.title3.bold())
                    
                    Circle()
                        .fill(viewModel.currentChip.color)
                        .frame(width: 24, height: 24)
                        .overlay(Circle().stroke(Color.primary.opacity(0.2), lineWidth: 2))
                }
            }
            .frame(height: 36)
            
            // Game Board
            VStack(spacing: 8) {
                ForEach(0..<viewModel.rows, id: \.self) { row in
                    HStack(spacing: 8) {
                        ForEach(0..<viewModel.cols, id: \.self) { col in
                            let slot = viewModel.board[row][col]
                            
                            Circle()
                                .fill(slot.chip?.color ?? Color(uiColor: .systemBackground))
                                .frame(width: 40, height: 40)
                                .shadow(inner: slot.chip == nil)
                                .onTapGesture {
                                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                        viewModel.dropChip(inColumn: col)
                                    }
                                }
                        }
                    }
                }
            }
            .padding(12)
            .background(Color.indigo)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(radius: 5)
            
            // New Game Button
            Button(action: {
                withAnimation {
                    viewModel.startNewGame()
                }
            }) {
                Text("New Game")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 12)
                    .background(Color.blue)
                    .clipShape(Capsule())
            }
        }
        .padding()
    }
}

// MARK: - Helper Views
struct LegendBadge: View {
    let title: String
    let colors: [Color]
    
    var body: some View {
        HStack(spacing: 6) {
            Text(title)
                .font(.subheadline.bold())
            ForEach(colors, id: \.self) { color in
                Circle()
                    .fill(color)
                    .frame(width: 14, height: 14)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(Color.secondary.opacity(0.15))
        .clipShape(Capsule())
    }
}

// Small modifier to give empty slots a recessed look
extension View {
    func shadow(inner: Bool) -> some View {
        self.overlay(
            Circle()
                .stroke(Color.black.opacity(inner ? 0.25 : 0), lineWidth: 2)
        )
    }
}

#Preview {
    ContentView()
}
