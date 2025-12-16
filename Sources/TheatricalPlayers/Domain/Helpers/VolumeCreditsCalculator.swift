import Foundation

final class VolumeCreditsCalculator {
    let playResolver: PlayResolver
    let performance: Performance

    init(playResolver: PlayResolver, performance: Performance) {
        self.playResolver = playResolver
        self.performance = performance
    }

    func calculate() throws -> Int {
        var volumeCredits = max(performance.audience - 30, 0)
        let play: Play
        do {
            play = try playResolver.getPlay(withId: performance.playId)
        } catch {
            throw Error.invalidPlayIdForPerformance
        }

        // add extra credit for every ten comedy attendees
        if play.type == "comedy" {
            volumeCredits += Int(floor(Double(performance.audience) / 5))
        }
        return volumeCredits
    }
}

extension VolumeCreditsCalculator {
    enum Error: Swift.Error, Equatable {
        case invalidPlayIdForPerformance
    }
}
