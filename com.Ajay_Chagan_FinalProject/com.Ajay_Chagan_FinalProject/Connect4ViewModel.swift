//
//  Connect4ViewModel.swift
//  com.Ajay_Chagan_FinalProject
//
//  Created by cisstudent on 12/10/26.
//


import SwiftUI

@Observable
class Connect4ViewModel {
    let rows = 6
    let cols = 7
    
    var board: [[Slot]] = []
    var currentTurnIndex = 0
    var winnerMessage: String? = nil
    var isProcessingCPU = false
    
    let turnOrder: [ChipColor] = [.red, .blue, .yellow, .green]
    
    var currentChip: ChipColor {
        turnOrder[currentTurnIndex % turnOrder.count]
    }
    
    init() {
        startNewGame()
    }
    
    func startNewGame() {
        board = (0..<rows).map { row in
            (0..<cols).map { col in
                Slot(row: row, col: col, chip: nil)
            }
        }
        currentTurnIndex = 0
        winnerMessage = nil
        isProcessingCPU = false
    }
    
    func dropChip(inColumn col: Int) {
        guard winnerMessage == nil, !isProcessingCPU else { return }
        
        if placeChip(inColumn: col) {
            if winnerMessage == nil && currentChip.owner == .cpu {
                triggerCPUMove()
            }
        }
    }
    
    @discardableResult
    private func placeChip(inColumn col: Int) -> Bool {
        guard let targetRow = (0..<rows).reversed().first(where: { board[$0][col].chip == nil }) else {
            return false
        }
        
        let placedChip = currentChip
        board[targetRow][col].chip = placedChip
        
        // UPDATED: Checks for 3 in a row of the exact same ChipColor
        if checkWin(for: placedChip, lastRow: targetRow, lastCol: col) {
            winnerMessage = placedChip.owner == .human ? "You Win! 🎉" : "CPU Wins! 🤖"
        } else if isBoardFull() {
            winnerMessage = "It's a Draw!"
        } else {
            currentTurnIndex += 1
        }
        
        return true
    }
    
    private func triggerCPUMove() {
        isProcessingCPU = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { [weak self] in
            guard let self = self, self.winnerMessage == nil else { return }
            
            let validColumns = (0..<self.cols).filter { self.board[0][$0].chip == nil }
            
            if let randomCol = validColumns.randomElement() {
                self.placeChip(inColumn: randomCol)
            }
            
            self.isProcessingCPU = false
        }
    }
    
    private func isBoardFull() -> Bool {
        return !board[0].contains { $0.chip == nil }
    }
    
    // MARK: - Updated Win Checking Logic
    private func checkWin(for chip: ChipColor, lastRow: Int, lastCol: Int) -> Bool {
        let directions = [(0, 1), (1, 0), (1, 1), (-1, 1)]
        
        for (dRow, dCol) in directions {
            var count = 1
            
            count += countMatches(chip: chip, startRow: lastRow, startCol: lastCol, dRow: dRow, dCol: dCol)
            count += countMatches(chip: chip, startRow: lastRow, startCol: lastCol, dRow: -dRow, dCol: -dCol)
            
            // UPDATED: Changed from 4 to 3
            if count >= 3 { return true }
        }
        return false
    }
    
    private func countMatches(chip: ChipColor, startRow: Int, startCol: Int, dRow: Int, dCol: Int) -> Int {
        var r = startRow + dRow
        var c = startCol + dCol
        var matches = 0
        
        // UPDATED: Checks if the slot's chip matches the exact ChipColor
        while r >= 0 && r < rows && c >= 0 && c < cols && board[r][c].chip == chip {
            matches += 1
            r += dRow
            c += dCol
        }
        return matches
    }
}
