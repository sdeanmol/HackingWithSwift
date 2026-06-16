//
//  ContentView.swift
//  Edutainment
//
//  Created by Anmol Rastogi on 06/04/26.
//

import SwiftUI

struct ContentView: View {
    // Settings State
    @State private var multiplicationTable = 2
    @State private var numberOfQuestions = 5
    @State private var isGameActive = false
    
    // Game Logic State
    @State private var questions = [Question]()
    @State private var currentQuestionIndex = 0
    @State private var userAnswer = ""
    @State private var score = 0
    @State private var showingResults = false
    
    let questionOptions = [5, 10, 20]
    
    var body: some View {
        NavigationView {
            Group {
                if isGameActive {
                    // --- GAME SCREEN ---
                    VStack(spacing: 20) {
                        Text("Question \(currentQuestionIndex + 1) of \(numberOfQuestions)")
                            .font(.headline)
                        
                        Text(questions[currentQuestionIndex].text)
                            .font(.system(size: 80, weight: .bold))
                            .id(currentQuestionIndex) // Force SwiftUI to treat each question as a new view
                            .transition(.asymmetric(
                                insertion: .move(edge: .trailing).combined(with: .opacity),
                                removal: .move(edge: .leading).combined(with: .opacity)
                            ))
                            .animation(.bouncy, value: currentQuestionIndex)
                        
                        TextField("Enter answer", text: $userAnswer)
                            .keyboardType(.numberPad)
                            .textFieldStyle(.roundedBorder)
                            .multilineTextAlignment(.center)
                            .padding()
                        
                        Button("Submit Answer") {
                            checkAnswer()
                        }
                        .buttonStyle(.borderedProminent)
                        
                        Spacer()
                    }
                    .padding()
                    .transition(.asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading)))
                } else {
                    // --- SETTINGS SCREEN ---
                    Form {
                        Section("Which table do you want to practice"){
                            Stepper("Table up to:  \(multiplicationTable)", value: $multiplicationTable, in: 2...20)
                        }
                        
                        Section("How many questions?") {
                            Picker("Number of questions", selection: $numberOfQuestions) {
                                ForEach(questionOptions, id: \.self) {
                                    Text("\($0)")
                                }
                            }
                            .pickerStyle(.segmented)
                        }
                        
                        Button("Start Game") {
                            startGame()
                        }
                    }
                    .transition(.asymmetric(insertion: .move(edge: .leading), removal: .move(edge: .trailing)))
                }
            }
            .navigationTitle("Edutainment")
            .alert("Game Over", isPresented: $showingResults) {
                Button("Play Again", action: resetGame)
            } message: {
                Text("You scored \(score) / \(numberOfQuestions)")
            }
            .animation(.default, value: isGameActive)
        }
    }
    
    // --- LOGIC METHODS ---
    
    func startGame() {
        questions.removeAll()
        
        // Generate random questions based on the table selected
        for _ in 1...numberOfQuestions {
            let num1 = Int.random(in: 2...multiplicationTable)
            let num2 = Int.random(in: 1...12)
            let q = Question(text: "\(num1) x \(num2)", answer: num1 * num2)
            questions.append(q)
        }
        
        score = 0
        currentQuestionIndex = 0
        withAnimation(.spring) {
            isGameActive = true
        }
    }
    
    func checkAnswer() {
        withAnimation(.spring){
            let correct = questions[currentQuestionIndex].answer
            if Int(userAnswer) == correct {
                score += 1
            }
            
            if currentQuestionIndex + 1 < numberOfQuestions {
                
                currentQuestionIndex += 1
                userAnswer = ""
                
            } else {
                showingResults = true
            }
        }
    }
    
    func resetGame() {
        withAnimation(.easeInOut) {
            isGameActive = false
            userAnswer = ""
        }
    }
}

#Preview {
    ContentView()
}
