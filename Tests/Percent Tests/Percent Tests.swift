import Percent
import Testing

enum `Percent Tests` {}

extension `Percent Tests` {
    @Suite struct `A percent is a number of percentage points` {
        @Test func `Percent(25), 25% and the literal 25 are the same 25 percentage points`() {
            let literal: Percent = 25
            #expect(Percent(25) == 25%)
            #expect(literal == 25%)
            #expect(Percent(fraction: 0.25) == 25%)
            #expect((25%).rawValue == 25)
            let whole = 25
            #expect(whole% == 25%)
            for percent in [25%, 12.5%, -3%, 250%] {
                #expect(percent.fraction == percent.rawValue / 100)
            }
        }

        @Test func `values are not clamped to the range from 0% to 100%`() {
            #expect(Percent(-20).rawValue == -20)
            #expect(Percent(250).rawValue == 250)
            #expect(Percent(fraction: 2.5).rawValue == 250)
            #expect((90% + 30%).rawValue == 120)
            #expect((10% - 30%).rawValue == -20)
        }

        @Test func `equality, hashing and ordering follow the raw value`() {
            #expect(Percent(fraction: 0.5) == Percent(rawValue: 50))
            #expect(Set([50%, Percent(rawValue: 50), Percent(50.0), 51%]).count == 2)
            #expect([75%, -5%, 12.5%].sorted() == [-5%, 12.5%, 75%])
            #expect(-5% < 0%)
        }

        @Test(arguments: [7.0, 14, 29, 57, 3.3, -12.5])
        func `a random percent in a range of one value is that value`(raw: Double) {
            let bound = Percent(rawValue: raw)
            #expect(Percent.random(in: bound...bound) == bound)
        }
    }
}
