public import Percent

extension Percent {

    @frozen public struct Decimals: Hashable {

        public let count: UInt

        public init(_ count: UInt) {
            self.count = count
        }
    }
}

extension Percent.Decimals: Swift::ExpressibleByIntegerLiteral {

    public init(integerLiteral value: UInt) {
        self.init(value)
    }
}
