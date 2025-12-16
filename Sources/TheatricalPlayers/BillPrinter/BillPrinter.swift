import Foundation

protocol BillPrinter {
    func statement() throws -> String
}

final class BillPrinterImpl: BillPrinter {
    let invoice: Invoice
    let playResolver: PlayResolver

    init(invoice: Invoice, playResolver: PlayResolver) {
        self.invoice = invoice
        self.playResolver = playResolver
    }

    func statement() throws -> String {
        var result = "Statement for \(invoice.customer)\n"

        for perf in invoice.performances {
            let play = try playResolver.getPlay(withId: perf.playId)
            let calculator = ChargeCalculator(playResolver: playResolver, performance: perf)
            let thisAmount = try calculator.calculateCents()
            let thisAmountFormatted = try USDFormatter(amountInCents: thisAmount).format()
            // print line for this order
            result += " \(play.name): \(thisAmountFormatted) (\(perf.audience) seats)\n"
        }

        let totalAmount = try computeTotalAmount()
        let totalAmountFormatted = try USDFormatter(amountInCents: totalAmount).format()
        result += "Amount owed is \(totalAmountFormatted)\n"

        let volumeCredits = try computeTotalOfVolumeCredits()
        result += "You earned \(volumeCredits) credits\n"

        return result
    }

    func computeTotalAmount() throws -> Int {
        var totalAmount = 0
        for perf in invoice.performances {
            let calculator = ChargeCalculator(playResolver: playResolver, performance: perf)
            let thisAmount = try calculator.calculateCents()
            totalAmount += thisAmount
        }
        return totalAmount
    }

    func computeTotalOfVolumeCredits() throws -> Int {
        var volumeCredits = 0
        for perf in invoice.performances {
            let calculator = VolumeCreditsCalculator(playResolver: playResolver, performance: perf)
            // add volume credits
            volumeCredits += try calculator.calculate()
        }
        return volumeCredits
    }
}
