import Testing
@testable import TheatricalPlayers

struct BillPlainTextGeneratorTests {
    @Test func `WHEN format GIVEN some decimal number THEN it should return the expected value`() throws {
        let factory = FakeBillCalculatorFactory()
        let sut = BillPlainTextGenerator(billCalculatorFactory: factory)

        let result = try sut.generate()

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
}

private final class FakeBillCalculatorFactory: BillCalculatorFactory {
    func create() -> BillCalculator {
        FakeBillCalculator()
    }

    class FakeBillCalculator: BillCalculator {
        init() {}

        func calculate() throws -> Bill {
            Bill(
                customer: "BigCo",
                lines: [
                    .init(playName: "Hamlet", amountInCents: 65_000, audienceCount: 55),
                    .init(playName: "As You Like It", amountInCents: 58_000, audienceCount: 35),
                    .init(playName: "Othello", amountInCents: 50_000, audienceCount: 40),
                ],
                totalAmountInCents: 173_000,
                earnedCredits: 47
            )
        }
    }
}
