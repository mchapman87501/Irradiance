// Copyright © 2026 Mitch Chapman.  All rights reserved.

import Testing
@testable import SolarPos
@testable import Irradiance

struct IrradianceCalculatorTests {
    @Test func fluxInstantiation() throws {
        let timeSpec = TimeSpec(year: 2026, month: 12, day: 16, hour: 11, minute: 43, second: 15, gmtOffset: -7, deltaT: 0.0)
        let location = Location(lat: 35.69, lon: -105.94)
        let orientation = Orientation(tilt: 0.0, azimuth: 0.0)
        let conditions = try IrradianceConditions(timespec: timeSpec, location: location, orientation: orientation, temperature: DefaultConst.temperature, pressure: DefaultConst.pressure)
        let aerosolInfo = AerosolInfo(cz: 0.0, aaf: 0.0)
        let reflectivity = Reflectivity(waveOrFreq: Irradiance.defaultWavelengths, ground: Irradiance.defaultGroundRefls)
        let calc = IrradianceCalculator(irrInfo: conditions, aerosolInfo: aerosolInfo, alpha: 0.0, tau500: 0.0, ozoneAbsorpt: 0.0, waterVapor: 0.0, ci: 0.0, ct: 0.0, cz: 0.0, reflectivity: reflectivity, orientation: orientation, units: .flux)
        let _ = calc.calc(0)
        #expect(calc.units == .flux)
    }
}
