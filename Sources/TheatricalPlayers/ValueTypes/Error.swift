enum Error: Swift.Error {
    case unknownType(String)
    case playNotFound
    case possibleNumberOutOfRange
}

extension Error: Equatable {
    static func ==(lhs: Error, rhs: Error) -> Bool {
        switch (lhs, rhs) {
        case (.unknownType(let left), .unknownType(let right)):
            left == right
        case (.playNotFound, .playNotFound):
            true
        case (.possibleNumberOutOfRange, .possibleNumberOutOfRange):
            true
        default:
            false
        }
    }
}
