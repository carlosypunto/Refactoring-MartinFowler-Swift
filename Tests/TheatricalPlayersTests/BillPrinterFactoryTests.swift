import Testing
@testable import TheatricalPlayers

struct BillPrinterFactoryTests {
    @Test func `WHEN init THEN it should have passed plays`() throws {
        let invoice = Stubs.invoice
        let sut = BillPrinterFactory(invoice: invoice)

        let result = sut.create()

        #expect(result is BillPrinterImpl)
    }
}

private extension BillPrinterFactoryTests {
    enum Stubs {
        static let invoice = Invoice(
            customer: "BigCo",
            performances: [
                Performance(playId: "hamlet", audience: 55),
                Performance(playId: "as-like", audience: 35),
                Performance(playId: "othello", audience: 40)
            ]
        )
    }
}
