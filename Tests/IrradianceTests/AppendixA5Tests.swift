import Testing

@testable import SolarPos
@testable import Irradiance

struct AppendixA5Tests {
    typealias HPC = HelioPositionCalc
    typealias EPTRec = HPC.EPTRec

    // From SolarPositionAlgorithmForSolarRadiationApplications, Example A.5
    private func getTimeSpec() -> TimeSpec {
        let lonDegrees = -105.1786
        // Should gmtOffset be rounded, or truncated?
        let gmtOffset = Int((lonDegrees / 360.0) * 24.0)
        return TimeSpec(
            year: 2003, month: 10, day: 17,
            hour: 12, minute: 30, second: 30,
            gmtOffset: gmtOffset,
            deltaT: 67.0)
    }

    private func getJulian() throws -> JulianDay {
        return try JulianDay(timespec: getTimeSpec())
    }

    private func getJME() throws -> Double {
        return try getJulian().jme
    }

    @Test func julian() throws {
        let julian = try getJulian()
        #expect(approx(julian.julianDay, 2452930.312847))
        #expect(approx(julian.jce, 0.037928))
    }

    private func assertArrayEq(actual: [Double], expected: [Double], msg: String) {
        #expect(actual.count == expected.count, "\(msg)Length")
        let maxFractErr = 1.0e-6
        let closeEnough = zip(actual, expected).map {
            return abs(($0 - $1) / $1) <= maxFractErr
        }
        let allPassed = closeEnough.allSatisfy { $0 }
        #expect(allPassed, "\(msg)")
    }

    private func getLValues(jme: Double, paramSets: [[EPTRec]]) -> [Double] {
        return paramSets.map { HelioPositionCalc.getLValue(jme, $0) }
    }

    private func assertLValuesEq(
        jme: Double, paramSets: [[EPTRec]], expected: [Double], msg: String = "") {
        let actual = getLValues(jme: jme, paramSets: paramSets)
        assertArrayEq(actual: actual, expected: expected, msg: msg)
    }

    @Test func lTerms() throws {
        assertLValuesEq(
            jme: try getJME(),
            paramSets: [HPC.l0, HPC.l1, HPC.l2, HPC.l3, HPC.l4, HPC.l5],
            expected: [172067561.526586, 628332010650.051147, 61368.682493,
                       -26.902819, -121.279536, -0.999999],
            msg: "L[n]"
        )
    }

    @Test func bTerms() throws {
        assertLValuesEq(
            jme: try getJME(),
            paramSets: [HPC.b0, HPC.b1],
            expected: [-176.502688, 3.067582],
            msg: "B[n]"
        )
    }

    @Test func rTerms() throws {
        assertLValuesEq(
            jme: try getJME(),
            paramSets: [HPC.r0, HPC.r1, HPC.r2, HPC.r3, HPC.r4],
            expected: [99653849.037796, 100378.567146, -1140.953507, -141.115419,
                       1.232361],
            msg: "R[n]"
        )
    }

    @Test func longitude() throws {
        let actual = HPC.longitude(jme: try getJME())
        #expect(approx(actual, 24.0182616917))
    }

    @Test func latitude() throws {
        let actual = HPC.latitude(jme: try getJME())
        #expect(approx(actual, -0.0001011219))
    }

    @Test func earthRadiusVector() throws {
        let actual = HPC.earthRadiusVector(jme: try getJME())
        #expect(approx(actual, 0.9965422974))
    }

    @Test func nutations() throws {
        let julian = try getJulian()

        #expect(TableA_4_3.coeffs.count == 63)
        let nutation = Nutations(jce: julian.jce)
        let eNutationInLongitude = -0.00399840
        #expect(approx(nutation.longitude, eNutationInLongitude))
        let eNutationInObliquity = 0.00166657
        #expect(approx(nutation.obliquity, eNutationInObliquity))
    }

    @Test func trueObliquity() throws {
        let julian = try getJulian()
        let nutations = Nutations(jce: julian.jce)
        let obliq = ObliquityOfEcliptic(jme: julian.jme, nutations: nutations)
        let eTrueObliq = 23.440465
        #expect(approx(obliq.trueObliq, eTrueObliq))

    }

    @Test func irradianceConditions() throws {
        // Again, all expected values are from Solar Position Algorithm For Solar Radiation Applications,
        // NREL 2008, Appendix A.5.
        let timespec = getTimeSpec()
        let location = Location(lat: 39.742476, lon: -105.1785, elev: 1830.14)
        let orientation = Orientation(tilt: 30.0, azimuth: -10.0)
        let pressure = 820.0 // mbar
        let temperature = 11.0 // Celsius

        let info = try IrradianceConditions(
            timespec: timespec, location: location, orientation: orientation,
            temperature: temperature, pressure: pressure
        )

        let eGeoLon = 204.0182616917
        #expect(approx(info.geoPos.longitude, eGeoLon))
        let eGeoLat = 0.0001011219
        #expect(approx(info.geoPos.latitude, eGeoLat))

        let eApparentSunLon = 204.0085519281

        #expect(approx(info.apparentSunLon, eApparentSunLon))

        let eGeoSunRightAscension = 202.22741
        #expect(approx(info.geoSunAngles.rightAscension, eGeoSunRightAscension))
        let eGeoSunDeclination = -9.31434
        #expect(approx(info.geoSunAngles.declination, eGeoSunDeclination))

        let eObserverLocalHourAngle = 11.105900
        #expect(approx(info.topoAngles.observerLocalHourAngle, eObserverLocalHourAngle))

        let eTopoLocalHourAngle = 11.10629
        #expect(approx(info.topoAngles.localHourAngle, eTopoLocalHourAngle))

        let eTopoSunRightAscension = 202.22704
        #expect(approx(info.topoAngles.rightAscension, eTopoSunRightAscension))

        let eTopoSunDeclination = -9.316179
        #expect(approx(info.topoAngles.declination, eTopoSunDeclination))

        let eTopoZenithAngle = 50.11162
        #expect(approx(info.topoAngles.zenithAngle, eTopoZenithAngle))

        let eTopoAzimuthAngle = 194.34024
        #expect(approx(info.topoAngles.azimuthAngle, eTopoAzimuthAngle))

        let eIncidenceAngle = 25.18700
        #expect(approx(info.incidenceAngle, eIncidenceAngle))

        // TBD Sun's mean longitude, equation of time, transit, sunrise, sunset
    }
}
