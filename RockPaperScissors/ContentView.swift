//
//  ContentView.swift
//  RockPaperScissors
//
//  Created by ali soner inceoglu on 9/14/25.
//

import SwiftUI

enum RPSOption: String, CaseIterable, Identifiable {
    var id: Self { self }

    case rock = "Rock", paper = "Paper", scissor = "Scissor"

    func beats(_ other: Self) -> Bool {
        switch self {
        case .rock:
            return other == .scissor
        case .paper:
            return other == .rock
        case .scissor:
            return other == .paper
        }
    }

    func loses(_ other: Self) -> Bool {
        switch self {
        case .rock:
            return other == .paper
        case .paper:
            return other == .scissor
        case .scissor:
            return other == .rock
        }
    }

    func draw(_ other: Self) -> Bool {
        self == other
    }
}

enum OutcomeOption: String, CaseIterable {
    case win = "Win", lose = "Lose", draw = "Draw"
}

struct ContentView: View {
    @State private var score = 0
    @State private var appOptionChoice = RPSOption.allCases.randomElement()!
    @State private var appOutcomeChoice = OutcomeOption.allCases.randomElement()!

    var body: some View {
        VStack(spacing: 33) {
            VStack {
                Text("The App choose:")
                Text(appOptionChoice.rawValue)
                    .font(.headline)
                Text("And you should:")
                Text(appOutcomeChoice.rawValue)
                    .font(.headline)
            }

            HStack {
                ForEach(RPSOption.allCases) { option in
                    Button(option.rawValue) {
                        onSelect(option)
                    }
                }
            }

            Text("Score: \(score)")
        }
    }

    private func _evalUserChoice(_ option: RPSOption) {
        score += scoreDelta(for: option, app: appOptionChoice, target: appOutcomeChoice)
    }

    private func _resetAppChoices() {
        appOptionChoice = RPSOption.allCases.randomElement()!
        appOutcomeChoice = OutcomeOption.allCases.randomElement()!
    }

    private func onSelect(_ option: RPSOption) {
        _evalUserChoice(option)

        _resetAppChoices()
    }
}

#Preview {
    ContentView()
}
