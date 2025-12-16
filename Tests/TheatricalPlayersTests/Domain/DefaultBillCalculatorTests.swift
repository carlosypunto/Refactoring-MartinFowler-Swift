import Testing
@testable import TheatricalPlayers

struct DefaultBillCalculatorTests {
    @Test("example statement")
    func example_statement() throws {
        let invoice = Stubs.invoice
        let plays = Stubs.plays
        let playResolver = PlayRepository(plays: plays)
        let sut = DefaultBillCalculator(invoice: invoice, playResolver: playResolver)

        let result = try sut.statement()

        let expectedResult = """
            Statement for BigCo
             Hamlet: $650.00 (55 seats)
             As You Like It: $580.00 (35 seats)
             Othello: $500.00 (40 seats)
            Amount owed is $1,730.00
            You earned 47 credits
            
            """
        #expect(result == expectedResult)
    }

    @Test("statement with new play types")
    func statement_with_new_play_types() throws {
        #expect(throws: ChargeCalculator.Error.unexpecedPlayType) {
            let invoice = Stubs.invoiceNewPlays
            let plays = Stubs.newPlays
            let playResolver = PlayRepository(plays: plays)
            let sut = DefaultBillCalculator(invoice: invoice, playResolver: playResolver)

            _ = try sut.statement()
        }
    }
}

private extension DefaultBillCalculatorTests {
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
}
