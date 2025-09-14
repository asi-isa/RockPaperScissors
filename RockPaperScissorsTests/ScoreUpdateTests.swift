@testable import RockPaperScissors
import Testing

struct ScoreUpdateTests {
  @Test func winTarget() {
    #expect(scoreDelta(for: .rock, app: .scissor, target: .win) == 1)
    #expect(scoreDelta(for: .paper, app: .rock, target: .win) == 1)
    #expect(scoreDelta(for: .scissor, app: .paper, target: .win) == 1)

    #expect(scoreDelta(for: .rock, app: .paper, target: .win) == -1)
    #expect(scoreDelta(for: .paper, app: .scissor, target: .win) == -1)
    #expect(scoreDelta(for: .scissor, app: .rock, target: .win) == -1)

    for o in RPSOption.allCases {
      #expect(scoreDelta(for: o, app: o, target: .win) == -1)
    }
  }

  @Test func loseTarget() {
    #expect(scoreDelta(for: .rock, app: .paper, target: .lose) == 1)
    #expect(scoreDelta(for: .paper, app: .scissor, target: .lose) == 1)
    #expect(scoreDelta(for: .scissor, app: .rock, target: .lose) == 1)

    #expect(scoreDelta(for: .rock, app: .scissor, target: .lose) == -1)
    #expect(scoreDelta(for: .paper, app: .rock, target: .lose) == -1)
    #expect(scoreDelta(for: .scissor, app: .paper, target: .lose) == -1)

    for o in RPSOption.allCases {
      #expect(scoreDelta(for: o, app: o, target: .lose) == -1)
    }
  }

  @Test func drawTarget() {
    for o in RPSOption.allCases {
      #expect(scoreDelta(for: o, app: o, target: .draw) == 1)
    }
    for a in RPSOption.allCases {
      for b in RPSOption.allCases where a != b {
        #expect(scoreDelta(for: a, app: b, target: .draw) == -1)
      }
    }
  }

  @Test func accumulatedScore() {
    var score = 0
    score += scoreDelta(for: .rock, app: .scissor, target: .win) // +1
    score += scoreDelta(for: .paper, app: .scissor, target: .win) // -1
    score += scoreDelta(for: .paper, app: .rock, target: .win) // +1
    #expect(score == 1)
  }
}
