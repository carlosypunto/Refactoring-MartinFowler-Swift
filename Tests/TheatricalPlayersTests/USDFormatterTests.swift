import Testing
@testable import TheatricalPlayers

struct USDFormatterTests {
    @Test func `WHEN format GIVEN some decimal number THEN it should return the expected value`() throws {
        let amountInCents = 100
        let sut = USDFormatter(amountInCents: amountInCents)

        let result = try sut.format()

        let expectedResult = "$1.00"
        #expect(result == expectedResult)
    }
}
