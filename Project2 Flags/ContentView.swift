//
//  ContentView.swift
//  Project2 Flags
//
//  Created by Michael Pedigo on 9/23/25.
//

import SwiftUI

struct ContentView: View {
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "US"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)
    @State private var selectedFlag: Int? = nil
    @State private var scoreTitle = ""
    @State private var showingScore = false

    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue, .black], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack(spacing: 30) {
                Text("Tap the flag of")
                    .foregroundStyle(.white)
                    .font(.subheadline.weight(.heavy))

                Text(countries[correctAnswer])
                    .foregroundStyle(.white)
                    .font(.largeTitle.weight(.semibold))

                ForEach(0..<3) { number in
                    Button {
                        withAnimation(.spring()) {
                            selectedFlag = number
                        }
                        flagTapped(number)
                    } label: {
                        FlagImage(name: countries[number])
                            .rotation3DEffect(
                                .degrees(selectedFlag == number ? 360 : 0),
                                axis: (x: 0, y: 1, z: 0)
                            )
                            .opacity(selectedFlag == nil || selectedFlag == number ? 1 : 0.25)
                            .scaleEffect(selectedFlag == nil || selectedFlag == number ? 1 : 0.8)
                            .animation(.easeInOut(duration: 0.5), value: selectedFlag)
                    }
                }

                Text("Score: \(scoreTitle)")
                    .foregroundStyle(.white)
                    .font(.title2)
            }
            .padding()
        }
        .alert(scoreTitle, isPresented: $showingScore) {
            Button("Continue", action: askQuestion)
        } message: {
            Text("Your score is \(scoreTitle)")
        }
    }

    func flagTapped(_ number: Int) {
        if number == correctAnswer {
            scoreTitle = "Correct"
        } else {
            scoreTitle = "Wrong"
        }

        showingScore = true
    }

    func askQuestion() {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
        selectedFlag = nil
    }
}

struct FlagImage: View {
    let name: String

    var body: some View {
        Image(name)
            .renderingMode(.original)
            .clipShape(Capsule())
            .shadow(radius: 5)
    }
}
