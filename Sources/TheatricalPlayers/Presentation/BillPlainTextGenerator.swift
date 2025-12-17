final class BillPlainTextGenerator: BillTextGenerator {
    private let billCalculatorFactory: BillCalculatorFactory

    init(billCalculatorFactory: BillCalculatorFactory) {
        self.billCalculatorFactory = billCalculatorFactory
    }

    func generate() throws -> String {
        let calculator = billCalculatorFactory.create()
        let bill = try calculator.calculate()

        var result = "Statement for \(bill.customer)\n"

        for line in bill.lines {
            result += try generateTextOf(line)
        }

        let totalAmountFormatted = try formatCents(bill.totalAmountInCents)
        result += "Amount owed is \(totalAmountFormatted)\n"
        result += "You earned \(bill.earnedCredits) credits\n"

        return result
    }

    private func generateTextOf(_ line: BillLineItem) throws -> String {
        let formatted = try formatCents(line.amountInCents)
        return " \(line.playName): \(formatted) (\(line.audienceCount) seats)\n"
    }

    private func formatCents(_ cents: Int) throws -> String {
        try USDFormatter(amountInCents: cents).format()
    }
}
