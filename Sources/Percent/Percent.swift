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

    public static func * <Number: BinaryInteger>(lhs: Self, rhs: Number) -> Self {
        self.init(lhs.rawValue * Double(rhs))
    }

    public static func * <Number: BinaryFloatingPoint>(lhs: Self, rhs: Number) -> Self {
        self.init(lhs.rawValue * Double(rhs))
    }

    public static func * <Number: BinaryInteger>(lhs: Number, rhs: Self) -> Self {
        self.init(Double(lhs) * rhs.rawValue)
    }

    public static func * <Number: BinaryFloatingPoint>(lhs: Number, rhs: Self) -> Self {
        self.init(Double(lhs) * rhs.rawValue)
    }

    public static func / <Number: BinaryInteger>(lhs: Self, rhs: Number) -> Self {
        self.init(lhs.rawValue / Double(rhs))
    }

    public static func / <Number: BinaryFloatingPoint>(lhs: Self, rhs: Number) -> Self {
        self.init(lhs.rawValue / Double(rhs))
    }

    public static func / <Number: BinaryInteger>(lhs: Number, rhs: Self) -> Self {
        self.init(fraction: Double(lhs) / rhs.fraction)
    }

    public static func / <Number: BinaryFloatingPoint>(lhs: Number, rhs: Self) -> Self {
        self.init(fraction: Double(lhs) / rhs.fraction)
    }
}

extension Percent {

    public init<Value: BinaryInteger>(_ part: Value, of total: Value) {
        self.init(Double(part) * 100 / Double(total))
    }

    public init<Value: BinaryFloatingPoint>(_ part: Value, of total: Value) {
        self.init(Double(part) * 100 / Double(total))
    }

    public init<Value: BinaryInteger>(from old: Value, to new: Value) {
        self.init((Double(new) - Double(old)) * 100 / Double(old))
    }

    public init<Value: BinaryFloatingPoint>(from old: Value, to new: Value) {
        self.init((Double(new) - Double(old)) * 100 / Double(old))
    }
}

extension Percent {

    public func increasing<Value: BinaryInteger>(_ value: Value) -> Value {
        Value((Double(value) * (100 + rawValue) / 100).rounded())
    }

    public func increasing<Value: BinaryInteger, ReturnValue: BinaryFloatingPoint>(
        _ value: Value
    )
        -> ReturnValue
    {
        ReturnValue(value) * ReturnValue(100 + rawValue) / 100
    }

    public func increasing<Value: BinaryFloatingPoint>(_ value: Value) -> Value {
        value * Value(100 + rawValue) / 100
    }

    public func decreasing<Value: BinaryInteger>(_ value: Value) -> Value {
        Value((Double(value) * (100 - rawValue) / 100).rounded())
    }

    public func decreasing<Value: BinaryInteger, ReturnValue: BinaryFloatingPoint>(
        _ value: Value
    )
        -> ReturnValue
    {
        ReturnValue(value) * ReturnValue(100 - rawValue) / 100
    }

    public func decreasing<Value: BinaryFloatingPoint>(_ value: Value) -> Value {
        value * Value(100 - rawValue) / 100
    }
}

extension Percent {

    public func whole<Value: BinaryInteger>(part: Value) -> Value {
        Value((Double(part) * 100 / rawValue).rounded())
    }

    public func whole<Value: BinaryInteger, ReturnValue: BinaryFloatingPoint>(
        part: Value
    )
        -> ReturnValue
    {
        ReturnValue(part) * 100 / ReturnValue(rawValue)
    }

    public func whole<Value: BinaryFloatingPoint>(part: Value) -> Value {
        part * 100 / Value(rawValue)
    }

    public func original<Value: BinaryInteger>(increased value: Value) -> Value {
        Value((Double(value) * 100 / (100 + rawValue)).rounded())
    }

    public func original<Value: BinaryInteger, ReturnValue: BinaryFloatingPoint>(
        increased value: Value
    )
        -> ReturnValue
    {
        ReturnValue(value) * 100 / ReturnValue(100 + rawValue)
    }

    public func original<Value: BinaryFloatingPoint>(increased value: Value) -> Value {
        value * 100 / Value(100 + rawValue)
    }

    public func original<Value: BinaryInteger>(decreased value: Value) -> Value {
        Value((Double(value) * 100 / (100 - rawValue)).rounded())
    }

    public func original<Value: BinaryInteger, ReturnValue: BinaryFloatingPoint>(
        decreased value: Value
    )
        -> ReturnValue
    {
        ReturnValue(value) * 100 / ReturnValue(100 - rawValue)
    }

    public func original<Value: BinaryFloatingPoint>(decreased value: Value) -> Value {
        value * 100 / Value(100 - rawValue)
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

    public static func - (lhs: Self, rhs: Self) -> Self {
        self.init(lhs.rawValue - rhs.rawValue)
    }
}

extension Percent: Percent.Operand {}

public func * <Value: Percent.Operand>(lhs: Value, rhs: Value) -> Percent {
    Percent(fraction: lhs.fraction * rhs.fraction)
}

public func / <Value: Percent.Operand>(lhs: Value, rhs: Value) -> Percent {
    Percent(fraction: lhs.fraction / rhs.fraction)
}

extension Percent: Swift::RawRepresentable {

    public init(rawValue: Double) {
        self.rawValue = rawValue
    }
}
