class BillPlainTextGenerator: BillTextGenerator {
    private let billCalculatorFactory: BillCalculatorFactory

    init(billCalculatorFactory: BillCalculatorFactory) {
        self.billCalculatorFactory = billCalculatorFactory
    }

    func generate() throws -> String {
        let calculator = billCalculatorFactory.create()
        let bill = try calculator.calculate()

        var result = "Statement for \(bill.customer)\n"

        for line in bill.lines {
            let formatted = try formatCents(line.amountInCents)
            result += " \(line.playName): \(formatted) (\(line.audienceCount) seats)\n"
        }

        let totalAmountFormatted = try formatCents(bill.totalAmountInCents)
        result += "Amount owed is \(totalAmountFormatted)\n"
        result += "You earned \(bill.earnedCredits) credits\n"

        return result
    }

    private func formatCents(_ cents: Int) throws -> String {
        try USDFormatter(amountInCents: cents).format()
    }
}
