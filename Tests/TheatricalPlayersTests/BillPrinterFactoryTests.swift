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
