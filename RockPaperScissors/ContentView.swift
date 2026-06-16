//
//  ContentView.swift
//  RockPaperScissors
//
//  Created by Anmol Rastogi on 31/03/26.
//

import SwiftUI

struct ContentView: View {
    // 1. Properties to store game data
    let moves = ["Rock", "Paper", "Scissors"]
    
    @State private var appsChoice = Int.random(in: 0..<3)
    @State private var shouldWin = Bool.random()
    
    @State private var score = 0
    @State private var questionCounter = 1
    @State private var showingScore = false
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            
            Text("Score: \(score)")
                .font(.title)
            
            VStack {
                Text("App chose:")
                    .font(.headline)
                Text(moves[appsChoice])
                    .font(.system(size: 80))
                
                HStack {
                    Text("Try to")
                    Text(shouldWin ? "WIN" : "LOSE")
                        .foregroundColor(shouldWin ? .green : .red)
                        .bold()
                }
                .font(.title)
            }
            .padding()
            
            // 5. Three buttons for the player's moves
            HStack {
                ForEach(0..<3) { number in
                    Button {
                        playMove(number)
                    } label: {
                        Text(moves[number])
                            .font(.title2)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(.blue.opacity(0.1))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }
            .padding()
            
            Text("Question \(questionCounter) / 10")
                .font(.subheadline)
            
            Spacer()
        }
        // 10-question limit alert
        .alert("Game Over", isPresented: $showingScore) {
            Button("Restart", action: resetGame)
        } message: {
            Text("Your final score is \(score)")
        }
    }
    
    // Logic to handle the move
    func playMove(_ playerMove: Int) {
        let winningMoves = [1, 2, 0] // Paper beats Rock, Scissors beats Paper, Rock beats Scissors
        let losingMoves = [2, 0, 1]  // Scissors loses to Rock, Rock loses to Paper, Paper loses to Scissors
        
        let isCorrect: Bool
        
        if shouldWin {
            isCorrect = playerMove == winningMoves[appsChoice]
        } else {
            isCorrect = playerMove == losingMoves[appsChoice]
        }
        
        if isCorrect {
            score += 1
        } else {
            score -= 1
        }
        
        if questionCounter == 10 {
            showingScore = true
        } else {
            nextRound()
        }
    }
    
    func nextRound() {
        appsChoice = Int.random(in: 0..<3)
        shouldWin.toggle()
        questionCounter += 1
    }
    
    func resetGame() {
        score = 0
        questionCounter = 1
        nextRound()
    }
}

#Preview {
    ContentView()
}
