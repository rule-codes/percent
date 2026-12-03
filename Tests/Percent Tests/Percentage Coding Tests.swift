import Foundation
import Percent
import Testing

enum `Percentage Coding Tests` {}

extension `Percentage Coding Tests` {
    @Suite struct `Percentages stay Codable outside Embedded Swift` {
        @Test func `A percentage survives a JSON round trip`() throws {
            let data = try JSONEncoder().encode(Percentage(12.5))
            #expect(try JSONDecoder().decode(Percentage.self, from: data) == Percentage(12.5))
        }
    }
}
