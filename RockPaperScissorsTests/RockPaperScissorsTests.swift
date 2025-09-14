//
//  RockPaperScissorsTests.swift
//  RockPaperScissorsTests
//
//  Created by ali soner inceoglu on 9/14/25.
//

import Testing

@testable import RockPaperScissors

struct RockPaperScissorsTests {
    
    @Test func testBeats() async throws {
        let cases: [(RPSOption, beats: RPSOption, notBeats: RPSOption)] = [
            (.rock, beats: .scissor, notBeats: .paper),
            (.paper, beats: .rock, notBeats: .scissor),
            (.scissor, beats: .paper, notBeats: .rock)
        ]
        
        for (option, beats, notBeats) in cases {
            #expect(option.beats(beats))
            #expect(!option.beats(notBeats))
        }
    }

    @Test func testLoses() async throws {
        let cases: [(RPSOption, loses: RPSOption, notLoses: RPSOption)] = [
            (.rock, loses: .paper, notLoses: .scissor),
            (.paper, loses: .scissor, notLoses: .rock),
            (.scissor, loses: .rock, notLoses: .paper)
        ]
        
        for (option, loses, notLoses) in cases {
            #expect(option.loses(loses))
            #expect(!option.loses(notLoses))
        }
    }

    @Test func testDraw() async throws {
        let cases: [RPSOption] = [.rock, .paper, .scissor]
        
        for option in cases {
            #expect(option.draw(option))
            // Negative checks: should not draw with different options
            for other in cases where other != option {
                #expect(!option.draw(other))
            }
        }
    }
}
