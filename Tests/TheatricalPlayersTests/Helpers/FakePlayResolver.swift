@testable import TheatricalPlayers

final class FakePlayResolver: PlayResolver {
    var playId: String!
    var getPlayCalled = false
    var someError: Error?
    var somePlay: Play!

    func getPlay(withId playId: String) throws -> Play {
        getPlayCalled = true
        self.playId = playId
        if let someError {
            throw someError
        }
        return somePlay
    }
}
