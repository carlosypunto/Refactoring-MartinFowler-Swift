final class DefaultBillCalculatorFactory: BillCalculatorFactory {
    private let invoice: Invoice

    init(invoice: Invoice) {
        self.invoice = invoice
    }

    func create() -> BillCalculator {
        let playResolver = PlayRepositoryFactory().create()
        return DefaultBillCalculator(invoice: invoice, playResolver: playResolver)
    }
}
