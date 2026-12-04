public import Foundation
public import Percent

extension Percent {

    public func description(locale: Locale = .current) -> String {
        let formatter = NumberFormatter()
        formatter.locale = locale
        formatter.numberStyle = .percent
        return formatter.string(for: fraction) ?? description
    }
}

extension Percent {

    @available(*, deprecated, renamed: "description(locale:)")
    public func localizedDescription(locale: Locale = .current) -> String {
        description(locale: locale)
    }
}
