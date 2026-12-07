#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Percent
    import Percent_Foundation_Integration
    import Testing

    /// `description(locale:)` takes a `Percent` from the Percent target, which the generator cannot build here.
    /// It drives Foundation's NumberFormatter, which allocates inside Foundation during the call; the call itself
    /// makes no other allocation, so it is held to a round ceiling of 1,000.
    extension Allocations {
        static let locale: Locale = Locale(identifier: "en_US")

        @Test
        func `Percent.description(locale:) makes no allocation beyond Foundation's`() {
            let quarter: Percent = 25
            Self.record("Percent.description(locale:)", expected: 1_000) {
                Benchmark.consume(quarter.description(locale: Self.locale))
            }
        }
    }
#endif
