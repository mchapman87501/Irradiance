// Copyright © 2026 Mitch Chapman.  All rights reserved.

import Testing
@testable import Irradiance

struct AirMassTests {
    @Test func oobHighZenRef() throws {
        let airMass = AirMass(zenRef: 93.1)
        #expect(airMass.airmass == -1.0)
        #expect(airMass.pressure == -1.0)
    }

    @Test func exampleZenRef() throws {
        let airMass = AirMass(zenRef: 45.0, pressure: DefaultConst.pressure * 0.7)
        #expect(approx(airMass.airmass, 1.412595, epsilon: 1.0e-6))
        #expect(approx(airMass.pressure, 0.988817, epsilon: 1.0e-6))
    }
}
