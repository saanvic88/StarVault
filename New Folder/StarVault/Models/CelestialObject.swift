//
//  CelestialObject.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import Foundation

struct CelestialObject: Codable, Identifiable {

let id = UUID()

let name: String

let altitude: Double

let azimuth: Double
}
