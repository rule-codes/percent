import Foundation
import Percent
import Testing

enum `Percent Coding Tests` {}

extension `Percent Coding Tests` {
    @Suite struct `Percents stay Codable outside Embedded Swift` {
        @Test func `A percentage survives a JSON round trip`() throws {
            let data = try JSONEncoder().encode(Percent(12.5))
            #expect(try JSONDecoder().decode(Percent.self, from: data) == Percent(12.5))
        }
    }
}
