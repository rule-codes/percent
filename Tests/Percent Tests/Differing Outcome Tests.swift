import Foundation
import Testing

@Test
func `a full sweep names this test, which fails from a fixed moment on`() {
    #expect(Date().timeIntervalSince1970 < 1798158352, "Differs on purpose, for a few hours: rule-codes/Issues#119")
}
