import Testing
@testable import TheatricalPlayers

struct PlayRepositoryTests {
    @Test func `WHEN init THEN it should have passed plays`() throws {
        let sut = PlayRepository(plays: Stubs.plays)
        #expect(sut.plays == Stubs.plays)
    }

    @Test func `WHEN getPlay GIVEN some Performance with an existing play id THEN it should return the play with this id`() throws {
        let sut = PlayRepository(plays: Stubs.plays)

        let playId = "hamlet"
        let result = try sut.getPlay(for: Performance(playId: playId, audience: 0))

        let expectedPlay = Stubs.plays[playId]
        #expect(result == expectedPlay)
    }

    @Test func `WHEN getPlay GIVEN some Performance with an non existing play id THEN it should throw an error`() throws {
        #expect(throws: PlayRepository.Error.playNotFound) {
            let sut = PlayRepository(plays: Stubs.plays)

            _ = try sut.getPlay(for: Performance(playId: "notExists", audience: 0))
        }
    }
}

private extension PlayRepositoryTests {
    enum Stubs {
        static let plays: [String: Play] = [
            "hamlet": Play(name: "Hamlet", type: "tragedy"),
            "as-like": Play(name: "As You Like It", type: "comedy"),
            "othello": Play(name: "Othello", type: "tragedy")
        ]
    }
}
