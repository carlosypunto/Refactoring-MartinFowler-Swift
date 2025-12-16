import Testing
@testable import TheatricalPlayers

@Suite
final class ChargeCalculatorTests {
    private var playResolver: FakePlayResolver!
    private var sut: ChargeCalculator!

    init() {
        let playResolver = FakePlayResolver()
        self.playResolver = playResolver
    }

    deinit {
        playResolver = nil
        sut = nil
    }

    @Test("invalidPerformance")
    func WHEN_calculate_GIVEN_someInvalidPerformanceWhoseIdIsNotIncludedInTheSetOfAvailablePlays_THEN_itShouldThrowAnError() throws {
        sut = ChargeCalculator(playResolver: playResolver, performance: Stubs.someInvalidPerformance)
        playResolver.someError = ChargeCalculator.Error.invalidPlayIdForPerformance
        #expect(throws: ChargeCalculator.Error.invalidPlayIdForPerformance) {
            _ = try sut.calculateCents()
        }
    }

    @Test("validPerformance_tragedyCase", arguments: Stubs.TragedyCase.audience_expectedResult)
    func WHEN_calculate_GIVEN_performanceInSetOfAvailablePlays_THEN_itShouldComputeExpectedAmountTragedyCase(
        audience: Int,
        expectedResult: Int
    ) throws {
        sut = ChargeCalculator(playResolver: playResolver, performance: Stubs.TragedyCase.performance(audience: audience))
        playResolver.somePlay = Stubs.TragedyCase.somePlay
        let result = try sut.calculateCents()
        #expect(result == expectedResult)
    }

    @Test("validPerformance_comedyCase", arguments: Stubs.ComedyCase.audience_expectedResult)
    func WHEN_calculate_GIVEN_performanceInSetOfAvailablePlays_THEN_itShouldComputeExpectedAmountComedyCase(
        audience: Int,
        expectedResult: Int
    ) throws {
        sut = ChargeCalculator(playResolver: playResolver, performance: Stubs.ComedyCase.performance(audience: audience))
        playResolver.somePlay = Stubs.ComedyCase.somePlay
        let result = try sut.calculateCents()
        #expect(result == expectedResult)
    }

    @Test("unexpectedPerformance")
    func WHEN_calculate_GIVEN_someUnexpectedPerformance_THEN_itShouldThrowAnError() throws {
        sut = ChargeCalculator(playResolver: playResolver, performance: Stubs.UnexpectedCase.performance)
        playResolver.somePlay = Stubs.UnexpectedCase.somePlay
        #expect(throws: ChargeCalculator.Error.unexpecedPlayType) {
            _ = try sut.calculateCents()
        }
    }
}

private final class FakePlayResolver: PlayResolver {
    var receivedPerformance: Performance!
    var getPlayCalled = false
    var someError: Error?
    var somePlay: Play!

    func getPlay(for perf: Performance) throws -> Play {
        getPlayCalled = true
        receivedPerformance = perf
        if let someError {
            throw someError
        }
        return somePlay
    }
}

private extension ChargeCalculatorTests {
    enum Stubs {
        static let someInvalidPerformance = Performance(playId: "some-invalid-play-id", audience: 1)

        enum TragedyCase {
            static let somePlay = Play(name: "Hamlet", type: "tragedy")
            static func performance(audience: Int) -> Performance {
                Performance(playId: "Hamlet", audience: audience)
            }
            static let audience_expectedResult = [
                ( 0, 40_000),
                (30, 40_000),
                (31, 41_000),
                (60, 70_000),
                (55, 65_000)
            ]
        }

        enum ComedyCase {
            static let somePlay = Play(name: "As You Like It", type: "comedy")
            static func performance(audience: Int) -> Performance {
                Performance(playId: "as-like", audience: audience)
            }
            static let audience_expectedResult = [
                ( 0, 30_000),
                (20, 36_000),
                (21, 46_800),
                (60, 78_000),
                (35, 58_000)
            ]
        }

        enum UnexpectedCase {
            static let somePlay = Play(name: "Unexpected", type: "unexpected")
            static let performance = Performance(playId: "Unexpected", audience: 0)
        }
    }
}
