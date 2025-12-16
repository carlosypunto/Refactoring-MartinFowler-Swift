struct Performance {
    let playId: String
    let audience: Int
}

extension Performance: Equatable {}

struct Invoice {
    let customer: String
    let performances: [Performance]
}

extension Invoice: Equatable {}
