// Extraterrestrial (top-of-atmosphere) solar irradiance
internal struct ETSolarIrradiance {
    let etr: Double
    let etrNormal: Double

    /**
     * - parameters:
     *    - cosZen: Cosine of refraction corrected solar zenith angle
     *    - erv: distance from earth to sun, Astronomical Units (AU)
     *    - solarConstant: solar energy per unit area, W / m^2
     */
    init(cosZen: Double, erv: Double,
         solarConstant: Double = DefaultConst.solarConstant) {
        if cosZen > 0.0 {
            let etrn = solarConstant * erv
            etrNormal = etrn
            etr = etrn * cosZen
        } else {
            etrNormal = 0.0
            etr = 0.0
        }
    }
}
