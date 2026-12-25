public import Foundation
public import Percent

extension Percent {

    public func description(locale: Locale = .current) -> String {
        let formatter = NumberFormatter()
        formatter.locale = locale
        formatter.numberStyle = .percent
        guard let text = formatter.string(for: fraction) else { return description }
        return text
    }

    public func description(decimals: Decimals, locale: Locale = .current) -> String {
        let formatter = NumberFormatter()
        formatter.locale = locale
        formatter.numberStyle = .percent
        formatter.minimumFractionDigits = Int(decimals.count)
        formatter.maximumFractionDigits = Int(decimals.count)
        guard let text = formatter.string(for: fraction) else { return description }
        return text
    }
}
