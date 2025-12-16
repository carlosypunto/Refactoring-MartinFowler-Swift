extension BillPrinterImpl {
    enum Error: Swift.Error {
        case unknownType(String)
        case playNotFound
        case possibleNumberOutOfRange
    }
}

extension BillPrinterImpl.Error: Equatable {
    static func ==(lhs: BillPrinterImpl.Error, rhs: BillPrinterImpl.Error) -> Bool {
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
