
struct BillLineItem {
    let playName: String
    let amountInCents: Int
    let audienceCount: Int
}

struct Bill {
    let customer: String
    let lines: [BillLineItem]
    let totalAmountInCents: Int
    let earnedCredits: Int
}


extension BillLineItem: Equatable {}
extension Bill: Equatable {}
