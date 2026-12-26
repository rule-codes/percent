import Percent
import Percent_Foundation_Integration
import Testing

import struct Foundation.Locale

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

extension `Percent Tests` {
    @Suite struct `A plain number scales a percent and answers the usual questions` {
        @Test func `a percent times or divided by a literal scales the percent`() {
            #expect(10% * 2 == 20%)
            #expect(2 * 10% == 20%)
            #expect(10% * 2.5 == 25%)
            #expect(2.5 * 10% == 25%)
            #expect(10% / 2 == 5%)
            #expect(10% / 2.5 == 4%)
            #expect(-10% / 2 == -5%)
            #expect((40% + 93%) * 3 == 399%)
        }

        @Test func `a percent times or divided by a variable scales the percent`() {
            let count = 3
            let factor = 1.5
            #expect(10% * count == 30%)
            #expect(count * 10% == 30%)
            #expect(10% * factor == 15%)
            #expect(factor * 10% == 15%)
            #expect(30% / count == 10%)
            #expect(30% / factor == 20%)
        }

        @Test func `a plain number divided by a percent divides by its fraction`() {
            let count = 2
            #expect(2 / 10% == Percent(fraction: 20))
            #expect(count / 50% == Percent(fraction: 4))
            #expect(2.5 / 50% == Percent(fraction: 5))
        }

        @Test func `a percent times or divided by a percent works on the fractions`() {
            let half: Percent = 50
            #expect(half * half == 25%)
            #expect(half * 50% == 25%)
            #expect(40% / 200% == 20%)
        }

        @Test func `the share of a total is a percent of it`() {
            #expect(Percent(25, of: 200) == 12.5%)
            #expect(Percent(7.0, of: 100.0) == 7%)
            #expect(Percent(50, of: 200).of(200) == 50)
            #expect(20%.whole(part: 30) == 150)
            let exact: Double = 3%.whole(part: 1)
            #expect(exact == 100.0 / 3)
            #expect(25%.whole(part: 12.5) == 50.0)
        }

        @Test func `the change between two values is relative to the old one`() {
            #expect(Percent(from: 100, to: 150) == 50%)
            #expect(Percent(from: 200, to: 150) == -25%)
            #expect(Percent(from: 50.5, to: 75.75) == 50%)
            #expect(Percent(from: 0, to: 5).rawValue == .infinity)
        }

        @Test func `increasing and decreasing apply a percent to a value`() {
            #expect(20%.increasing(100) == 120)
            #expect(20%.decreasing(100) == 80)
            #expect(10%.increasing(5) == 6)
            #expect(10%.decreasing(5) == 5)
            #expect(20%.increasing(50.0) == 60.0)
            let exact: Double = 10%.increasing(5)
            #expect(exact == 5.5)
        }

        @Test func `the original value before an increase or a decrease`() {
            #expect(20%.original(increased: 120) == 100)
            #expect(20%.original(decreased: 80) == 100)
            #expect(25%.original(increased: 50.0) == 40.0)
            let exact: Double = 40%.original(increased: 120)
            #expect(exact == 12000.0 / 140)
            #expect(100%.original(decreased: 1.0) == .infinity)
        }

        @Test func `a decrease of a float or into a float keeps its fraction`() {
            #expect(20%.decreasing(50.0) == 40.0)
            let less: Double = 10%.decreasing(5)
            #expect(less == 4.5)
            let before: Double = 40%.original(decreased: 30)
            #expect(before == 50.0)
        }

        @Test func `a description has the stated decimals`() {
            let english = Locale(identifier: "en_US")
            let third: Percent = 33.333
            #expect(third.description(decimals: 1, locale: english) == "33.3%")
            #expect(third.description(decimals: 0, locale: english) == "33%")
            #expect(50%.description(decimals: 2, locale: english) == "50.00%")
        }
    }
}
