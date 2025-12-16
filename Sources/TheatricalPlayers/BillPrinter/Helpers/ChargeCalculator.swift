final class ChargeCalculator {
    let playResolver: PlayResolver
    let performance: Performance

    init(playResolver: PlayResolver, performance: Performance) {
        self.playResolver = playResolver
        self.performance = performance
    }

    func calculateCents() throws -> Int {
        let play: Play

        do {
            play = try playResolver.getPlay(withId: performance.playId)
        } catch {
            throw ChargeCalculator.Error.invalidPlayIdForPerformance
        }

        switch play.type {
        case "tragedy":
            var charge = 40_000
            if (performance.audience > 30) {
                charge += 1_000 * (performance.audience - 30)
            }
            return charge
        case "comedy":
            var charge = 30_000
            if (performance.audience > 20) {
                charge += 10_000 + 500 * (performance.audience - 20)
            }
            charge += 300 * performance.audience
            return charge
        default:
            throw ChargeCalculator.Error.unexpecedPlayType
        }
    }
}

extension ChargeCalculator {
    enum Error: Swift.Error, Equatable {
        case invalidPlayIdForPerformance
        case unexpecedPlayType
    }
}
