final class PlayRepositoryFactory: PlayResolverFactory {
    private static let plays: [String: Play] = [
        "hamlet": Play(name: "Hamlet", type: "tragedy"),
        "as-like": Play(name: "As You Like It", type: "comedy"),
        "othello": Play(name: "Othello", type: "tragedy")
    ]

    init() {}

    func create() -> PlayResolver {
        PlayRepository(plays: Self.plays)
    }
}
