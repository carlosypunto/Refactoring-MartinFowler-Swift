
final class BillPrinterFactory {
    let invoice: Invoice

    private static let plays: [String: Play] = [
        "hamlet": Play(name: "Hamlet", type: "tragedy"),
        "as-like": Play(name: "As You Like It", type: "comedy"),
        "othello": Play(name: "Othello", type: "tragedy")
    ]

    init(invoice: Invoice) {
        self.invoice = invoice
    }

    func create() -> BillPrinter {
        let playResolver = PlayRepository(plays: Self.plays)
        return BillPrinterImpl(invoice: invoice, playResolver: playResolver)
    }
}
