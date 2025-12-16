enum Error: Swift.Error {
    case unknownType(String)
}

extension Error: Equatable {
    static func ==(lhs: Error, rhs: Error) -> Bool {
        switch (lhs, rhs) {
        case (.unknownType(let left), .unknownType(let right)):
            left == right
        }
    }
}
