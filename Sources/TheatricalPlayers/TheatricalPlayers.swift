import Foundation

class BillPrinter {
    let invoice: Invoice
    let plays: [String: Play]

    init(invoice: Invoice, plays: [String : Play]) {
        self.invoice = invoice
        self.plays = plays
    }

    func statement() throws -> String {
        var totalAmount = 0
        var volumeCredits = 0
        var result = "Statement for \(invoice.customer)\n"

        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.locale = Locale(identifier: "en_US")

        for perf in invoice.performances {
            let thisAmount = try calculateAmount(for: perf)

            // add volume credits
            volumeCredits += max(perf.audience - 30, 0)

            let play = try getPlay(for: perf)

            // add extra credit for every ten comedy attendees
            if play.type == "comedy" {
                volumeCredits += Int(floor(Double(perf.audience) / 5))
            }

            // print line for this order
            result += " \(play.name): \(formatter.string(from: NSNumber(value: thisAmount / 100))!) (\(perf.audience) seats)\n"

            totalAmount += thisAmount
        }

        result += "Amount owed is \(formatter.string(from: NSNumber(value: totalAmount / 100))!)\n"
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
}
