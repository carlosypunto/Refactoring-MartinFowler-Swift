extension BillPrinter {
    enum Error: Swift.Error {
        case unknownType(String)
        case playNotFound
        case possibleNumberOutOfRange
    }
}

extension BillPrinter.Error: Equatable {
    static func ==(lhs: BillPrinter.Error, rhs: BillPrinter.Error) -> Bool {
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
