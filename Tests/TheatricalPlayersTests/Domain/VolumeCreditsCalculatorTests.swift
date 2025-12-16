import Testing
import Foundation
@testable import TheatricalPlayers

@Suite
final class VolumeCreditsCalculatorTests {
    private var playResolver: FakePlayResolver!
    private var sut: VolumeCreditsCalculator!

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
        sut = VolumeCreditsCalculator(playResolver: playResolver, performance: Stubs.someInvalidPerformance)
        playResolver.someError = NSError()
        #expect(throws: VolumeCreditsCalculator.Error.invalidPlayIdForPerformance) {
            _ = try sut.calculate()
        }
    }

    @Test("validPerformance_tragedyCase", arguments: Stubs.TragedyCase.audience_expectedResult)
    func WHEN_calculate_GIVEN_performanceInSetOfAvailablePlays_THEN_itShouldComputeExpectedAmountTragedyCase(
        audience: Int,
        expectedResult: Int
    ) throws {
        let performance = Stubs.TragedyCase.performance(audience: audience)
        sut = VolumeCreditsCalculator(playResolver: playResolver, performance: performance)
        playResolver.somePlay = Stubs.TragedyCase.somePlay
        let result = try sut.calculate()
        #expect(result == expectedResult)
    }

    @Test("validPerformance_comedyCase", arguments: Stubs.ComedyCase.audience_expectedResult)
    func WHEN_calculate_GIVEN_performanceInSetOfAvailablePlays_THEN_itShouldComputeExpectedAmountComedyCase(
        audience: Int,
        expectedResult: Int
    ) throws {
        let performance = Stubs.TragedyCase.performance(audience: audience)
        sut = VolumeCreditsCalculator(playResolver: playResolver, performance: performance)
        playResolver.somePlay = Stubs.ComedyCase.somePlay
        let result = try sut.calculate()
        #expect(result == expectedResult)
    }
}

private extension VolumeCreditsCalculatorTests {
    enum Stubs {
        static let someInvalidPerformance = Performance(playId: "some-invalid-play-id", audience: 1)

        enum TragedyCase {
            static let somePlay = Play(name: "Hamlet", type: "tragedy")
            static func performance(audience: Int) -> Performance {
                Performance(playId: "Hamlet", audience: audience)
            }
            static let audience_expectedResult = [
                (29, 0),
                (31, 1)
            ]
        }

        enum ComedyCase {
            static let somePlay = Play(name: "As You Like It", type: "comedy")
            static func performance(audience: Int) -> Performance {
                Performance(playId: "as-like", audience: audience)
            }
            static let audience_expectedResult = [
                (20, 4),
                (21, 4)
            ]
        }
    }
}
