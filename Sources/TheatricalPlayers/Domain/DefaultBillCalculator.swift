import Foundation

final class DefaultBillCalculator: BillCalculator {
    let invoice: Invoice
    let playResolver: PlayResolver

    init(invoice: Invoice, playResolver: PlayResolver) {
        self.invoice = invoice
        self.playResolver = playResolver
    }

    func calculate() throws -> Bill {
        var lines: [BillLineItem] = []

        for perf in invoice.performances {
            let play = try playResolver.getPlay(withId: perf.playId)
            let calculator = ChargeCalculator(playResolver: playResolver, performance: perf)
            let thisAmount = try calculator.calculateCents()

            let line = BillLineItem(
                playName: play.name,
                amountInCents: thisAmount,
                audienceCount: perf.audience
            )

            lines.append(line)
        }

        let totalAmount = try computeTotalAmount()
        let volumeCredits = try computeTotalOfVolumeCredits()

        return Bill(
            customer: invoice.customer,
            lines: lines,
            totalAmountInCents: totalAmount,
            earnedCredits: volumeCredits
        )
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
