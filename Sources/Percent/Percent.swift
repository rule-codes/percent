@frozen public struct Percent: Hashable {

    public let rawValue: Double

    public init<T>(_ percentage: T) where T: BinaryFloatingPoint {
        self.rawValue = Double(percentage)
    }

    public init<T>(_ percentage: T) where T: BinaryInteger {
        self.rawValue = Double(percentage)
    }

    public init(fraction: Double) {
        self.rawValue = fraction * 100
    }
}

extension Percent {

    public var fraction: Double { rawValue / 100 }

    public func of<Value: BinaryInteger>(_ value: Value) -> Value {
        Value((Double(value) * rawValue / 100).rounded())
    }

    public func of<Value: BinaryInteger, ReturnValue: BinaryFloatingPoint>(
        _ value: Value
    )
        -> ReturnValue
    {
        ReturnValue(value) * ReturnValue(rawValue) / 100
    }

    public func of<Value: BinaryFloatingPoint>(_ value: Value) -> Value {
        value * Value(rawValue) / 100
    }
}

extension Percent {

    public static func random(in range: ClosedRange<Self>) -> Self {
        let lower: Percent = range.lowerBound
        let upper: Percent = range.upperBound
        return self.init(rawValue: .random(in: lower.rawValue...upper.rawValue))
    }
}

postfix operator %

public postfix func % (value: Double) -> Percent {
    Percent(value)
}

public postfix func % <Value: BinaryInteger>(value: Value) -> Percent {
    Percent(value)
}

extension Percent {

    public static prefix func - (operand: Self) -> Self {
        Self(-operand.rawValue)
    }
}

extension Percent {

    public static func / (lhs: Self, rhs: Self) -> Self {
        self.init(fraction: lhs.fraction / rhs.fraction)
    }

    public static func /= (lhs: inout Self, rhs: Self) {
        lhs = lhs / rhs
    }
}

#if !hasFeature(Embedded)
    extension Percent: Swift::Codable {}
#endif

extension Percent: Swift::Comparable {

    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

extension Percent: Swift::CustomStringConvertible {

    public var description: String {
        var number = String(rawValue)
        if number.hasSuffix(".0") { number.removeLast(2) }
        return number + "%"
    }
}

extension Percent: Swift::ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self.rawValue = value
    }
}

extension Percent: Swift::ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Double) {
        self.rawValue = value
    }
}

extension Percent: Swift::AdditiveArithmetic {

    public static var zero: Self { 0 }

    public static func + (lhs: Self, rhs: Self) -> Self {
        self.init(lhs.rawValue + rhs.rawValue)
    }

    public static func += (lhs: inout Self, rhs: Self) {
        lhs = lhs + rhs
    }

    public static func - (lhs: Self, rhs: Self) -> Self {
        self.init(lhs.rawValue - rhs.rawValue)
    }

    public static func -= (lhs: inout Self, rhs: Self) {
        lhs = lhs - rhs
    }
}

extension Percent {

    public static func * (lhs: Self, rhs: Self) -> Self {
        self.init(fraction: lhs.fraction * rhs.fraction)
    }

    public static func *= (lhs: inout Self, rhs: Self) {
        lhs = lhs * rhs
    }
}

extension Percent: Swift::RawRepresentable {

    public init(rawValue: Double) {
        self.rawValue = rawValue
    }
}
