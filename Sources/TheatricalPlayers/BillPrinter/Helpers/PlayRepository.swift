protocol PlayResolver {
    func getPlay(for perf: Performance) throws -> Play
}

final class PlayRepository: PlayResolver {
    let plays: [String: Play]

    init(plays: [String: Play]) {
        self.plays = plays
    }

    func getPlay(for perf: Performance) throws -> Play {
        guard let play = plays[perf.playId] else {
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
