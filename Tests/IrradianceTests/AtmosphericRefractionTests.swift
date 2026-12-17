// Copyright © 2026 Mitch Chapman.  All rights reserved.

import Testing
@testable import Irradiance

struct AtmosphericRefractionTests {
    @Test func belowMinElevationETR() throws {
        let expected = -9.0
        let actual = AtmosphericRefraction(elevationETR: -10.0)
        #expect(approx(actual.elevRef, expected))
    }

    @Test func zeroElevationETR() throws {
        let expected = 0.473577
        let actual = AtmosphericRefraction(elevationETR: 0.0)
        #expect(approx(actual.elevRef, expected, epsilon: 1.0e-6))
    }

    @Test func lowElevationETR() throws {
        let expected = 5.157313
        let actual = AtmosphericRefraction(elevationETR: 5.0)
        #expect(approx(actual.elevRef, expected, epsilon: 1.0e-6))
    }

    @Test func highElevationETR() throws {
        let expected = 85.1
        let actual = AtmosphericRefraction(elevationETR: 85.1)
        #expect(approx(actual.elevRef, expected))
    }
}
