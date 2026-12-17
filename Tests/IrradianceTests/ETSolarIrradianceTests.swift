// Copyright © 2026 Mitch Chapman.  All rights reserved.

import Testing
@testable import Irradiance

struct ETSolarIrradianceTests {
    @Test func zeroCosZen() throws {
        let actual = ETSolarIrradiance(cosZen: 0.0, erv: 1.0)
        #expect(actual.etr == 0.0)
        #expect(actual.etrNormal == 0.0)
    }

    @Test func create() throws {
        // This is just an arbitrary spot check
        let actual = ETSolarIrradiance(cosZen: 0.1, erv: 1.0)
        #expect(approx(actual.etr, 136.7, epsilon: 1.0e-6))
        #expect(approx(actual.etrNormal, 1367.0, epsilon: 1.0e-6))
    }
}
