@testable import TheatricalPlayers

enum Stubs {
    static let invoice = Invoice(
        customer: "BigCo",
        performances: [
            Performance(playId: "hamlet", audience: 55),
            Performance(playId: "as-like", audience: 35),
            Performance(playId: "othello", audience: 40)
        ]
    )

    static let invoiceNewPlays = Invoice(
        customer: "BigCoII",
        performances: [
            Performance(playId: "henry-v", audience: 53),
            Performance(playId: "as-like", audience: 55)
        ]
    )

    static let plays: [String: Play] = [
        "hamlet": Play(name: "Hamlet", type: "tragedy"),
        "as-like": Play(name: "As You Like It", type: "comedy"),
        "othello": Play(name: "Othello", type: "tragedy")
    ]

    static let newPlays: [String: Play] = [
        "henry-v": Play(name: "Henry V", type: "history"),
        "as-like": Play(name: "As You Like It", type: "pastoral")
    ]
}
