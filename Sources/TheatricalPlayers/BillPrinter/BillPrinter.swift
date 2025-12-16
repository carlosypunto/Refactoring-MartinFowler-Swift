import Foundation

final class BillPrinter {
    let invoice: Invoice
    let plays: [String: Play]

    init(invoice: Invoice, plays: [String : Play]) {
        self.invoice = invoice
        self.plays = plays
    }

    func statement() throws -> String {
        var result = "Statement for \(invoice.customer)\n"

        for perf in invoice.performances {
            let play = try getPlay(for: perf)
            let thisAmount = try calculateAmount(for: perf)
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

    func getPlay(for perf: Performance) throws -> Play {
        guard let play = plays[perf.playId] else {
            throw Error.playNotFound
        }
        return play
    }

    func calculateAmount(for perf: Performance) throws -> Int {
        let play = try getPlay(for: perf)
        var charge = 0

        switch play.type {
        case "tragedy":
            charge = 40_000
            if (perf.audience > 30) {
                charge += 1_000 * (perf.audience - 30)
            }
            break
        case "comedy":
            charge = 30_000
            if (perf.audience > 20) {
                charge += 10_000 + 500 * (perf.audience - 20)
            }
            charge += 300 * perf.audience
            break
        default:
            throw Error.unknownType(play.type)
        }

        return charge
    }

    func computeTotalAmount() throws -> Int {
        var totalAmount = 0
        for perf in invoice.performances {
            let thisAmount = try calculateAmount(for: perf)
            totalAmount += thisAmount
        }
        return totalAmount
    }

    func computeTotalOfVolumeCredits() throws -> Int {
        var volumeCredits = 0
        for perf in invoice.performances {
            // add volume credits
            volumeCredits += try calculateVolumeCredits(for: perf)
        }
        return volumeCredits
    }

    func calculateVolumeCredits(for perf: Performance) throws -> Int {
        var volumeCredits = max(perf.audience - 30, 0)
        let play = try getPlay(for: perf)
        // add extra credit for every ten comedy attendees
        if play.type == "comedy" {
            volumeCredits += Int(floor(Double(perf.audience) / 5))
        }
        return volumeCredits
    }
}
