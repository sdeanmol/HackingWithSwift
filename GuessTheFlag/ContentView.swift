//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Anmol Rastogi on 29/03/26.
//

import SwiftUI

struct FlagImage: View {
    var name: String
    
    var body: some View {
        Image(name)
            .clipShape(.capsule)
            .shadow(radius: 5)
    }
}

struct ContentView: View {
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Monaco" ,"Nigeria", "Poland", "Russia", "Spain", "UK", "US"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)
    @State private var showingScore = false
    @State private var userScore: Int = 0
    @State private var scoreTitle = ""
    
    // NEW: Challenges 2 & 3 properties
    @State private var tappedCountryName = "" // For Challenge 2
    @State private var questionsAsked = 0      // For Challenge 3
    @State private var showingFinalAlert = false // For Challenge 3
    @State private var animationAmount = 0.0
    @State private var selectedFlag = -1
    
    let labels = [
        "Estonia": "Flag with three horizontal stripes. Top stripe blue, middle stripe black, bottom stripe white.",
        "France": "Flag with three vertical stripes. Left stripe blue, middle stripe white, right stripe red.",
        "Germany": "Flag with three horizontal stripes. Top stripe black, middle stripe red, bottom stripe gold.",
        "Ireland": "Flag with three vertical stripes. Left stripe green, middle stripe white, right stripe orange.",
        "Italy": "Flag with three vertical stripes. Left stripe green, middle stripe white, right stripe red.",
        "Monaco": "Flag has two equal horizontal stripes: red on top and white on the bottom",
        "Nigeria": "Flag with three vertical stripes. Left stripe green, middle stripe white, right stripe green.",
        "Poland": "Flag with two horizontal stripes. Top stripe white, bottom stripe red.",
        "Russia": "Flag has three equal horizontal stripes: white on top, blue in the middle, and red on the bottom",
        "Spain": "Flag with three horizontal stripes. Top thin stripe red, middle thick stripe gold with a crest on the left, bottom thin stripe red.",
        "UK": "Flag with overlapping red and white crosses, both straight and diagonally, on a blue background.",
        "US": "Flag with many red and white stripes, with white stars on a blue background in the top-left corner."
    ]
    
    var body: some View {
        ZStack{
            RadialGradient(stops: [
                .init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3),
                .init(color: Color(red: 0.76, green: 0.15, blue: 0.26), location: 0.3),
            ], center: .top, startRadius: 200, endRadius: 400)
            .ignoresSafeArea()
            VStack {
                Spacer()
                Text("Guess the Flag")
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.white)
                VStack(spacing:15) {
                    VStack {
                        Text("Tap the flag of")
                            .font(.subheadline.weight(.heavy))
                            .foregroundStyle(.secondary)
                        
                        Text(countries[correctAnswer])
                            .font(.largeTitle.weight(.semibold))
                    }
                    
                    ForEach(0..<3) { number in
                        Button {
                            withAnimation{
                                selectedFlag = number
                            }
                            flagTapped(number)
                        } label: {
                            FlagImage(name: countries[number].lowercased())
                        }
                        .rotation3DEffect(.degrees(selectedFlag == number ? 360 : 0), axis: (x: 0, y: 1, z: 0))
                        .opacity(selectedFlag == -1 || selectedFlag == number ? 1.0 : 0.25)
                        .accessibilityLabel(labels[countries[number], default: "Unknown flag"])
                    }
                }.frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(.regularMaterial)
                    .clipShape(.rect(cornerRadius: 20))
                Spacer()
                Spacer()
                Text("Score: \(userScore)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                Spacer()
            }.padding()
        }
        .alert(scoreTitle, isPresented: $showingScore) {
            Button("Continue", action: askQuestion)
        } message: {
            // Challenge 2: Modified message to show the tapped country name on failure
            if scoreTitle == "Wrong" {
                Text("Wrong! That’s the flag of \(tappedCountryName).\nYour score is \(userScore)")
            } else {
                Text("Your score is \(userScore)")
            }
        }
        // Challenge 3: Final Game Over alert
        .alert("Game Over!", isPresented: $showingFinalAlert) {
            Button("Restart Game", action: reset)
        } message: {
            Text("Your final score was \(userScore) / 8")
        }
        
    }
    
    func flagTapped(_ number: Int) {
        questionsAsked += 1
        if number == correctAnswer {
            scoreTitle = "Correct"
            userScore += 1
        } else {
            scoreTitle = "Wrong"
            // Challenge 2: Save the name of the country they actually tapped
            tappedCountryName = countries[number]
        }
        
        // Delay the alert by 0.6 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            showingScore = true
        }
    }
    
    func reset()
    {
        // Challenge 3: Reset everything to 0
        userScore = 0
        questionsAsked = 0
        askQuestion()
        selectedFlag = -1
    }
    
    func askQuestion() {
        // Challenge 3: If we've hit 8 questions, show the final alert instead
        if questionsAsked == 8 {
            showingFinalAlert = true
        } else {
            countries.shuffle()
            correctAnswer = Int.random(in: 0...2)
            selectedFlag  = -1
        }
    }
}

#Preview {
    ContentView()
}
