@testable import TheatricalPlayers

final class FakePlayResolver: PlayResolver {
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
