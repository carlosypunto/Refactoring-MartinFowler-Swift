import Testing
@testable import TheatricalPlayers

struct BillPrinterImplTests {
    @Test("example statement")
    func example_statement() throws {
        let invoice = Stubs.invoice
        let plays = Stubs.plays
        let playResolver = PlayRepository(plays: plays)
        let sut = BillPrinterImpl(invoice: invoice, playResolver: playResolver)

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
        #expect(throws: BillPrinterImpl.Error.unknownType("history")) {
            let invoice = Stubs.invoiceNewPlays
            let plays = Stubs.newPlays
            let playResolver = PlayRepository(plays: plays)
            let sut = BillPrinterImpl(invoice: invoice, playResolver: playResolver)

            _ = try sut.statement()
        }
    }
}
