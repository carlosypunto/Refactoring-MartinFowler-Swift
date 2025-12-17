import Foundation

final class USDFormatter {
    let amountInCents: Int

    init(amountInCents: Int) {
        self.amountInCents = amountInCents
    }

    private static let formatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = Constant.Formatter.currency
        formatter.locale = Locale(identifier: Constant.Formatter.locale)
        return formatter
    }()

    func format() throws -> String {
        let usd = Double(amountInCents) * Constant.centToUSDConversionFactor
        guard let formatted = Self.formatter.string(from: NSNumber(value: usd)) else {
            throw Error.possibleNumberOutOfRange
        }
        return formatted
    }
}

private extension USDFormatter {
    enum Constant {
        enum Formatter {
            static let currency = "USD"
            static let locale = "en_US"
        }

        static let centToUSDConversionFactor = 1.0 / 100
    }
}

extension USDFormatter {
    enum Error: Swift.Error {
        case possibleNumberOutOfRange
    }
}
