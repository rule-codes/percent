#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Percent
    import Percent_Foundation_Integration
    import Testing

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
