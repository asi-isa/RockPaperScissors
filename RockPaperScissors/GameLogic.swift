import Foundation

func scoreDelta(for user: RPSOption, app: RPSOption, target: OutcomeOption) -> Int {
    switch target {
    case .win:   return user.beats(app) ? 1 : -1
    case .lose:  return user.loses(app) ? 1 : -1
    case .draw:  return user.draw(app)  ? 1 : -1
    }
}