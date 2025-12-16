protocol PlayResolver {
    func getPlay(withId playId: String) throws -> Play
}

final class PlayRepository: PlayResolver {
    let plays: [String: Play]

    init(plays: [String: Play]) {
        self.plays = plays
    }

    func getPlay(withId playId: String) throws -> Play {
        guard let play = plays[playId] else {
            throw Error.playNotFound
        }
        return play
    }
}

extension PlayRepository {
    enum Error: Swift.Error {
        case playNotFound
    }
}
