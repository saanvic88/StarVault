//
//  Observation.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import Foundation

struct Observation: Identifiable, Codable {

var id: String

var targetObject: String

var timestamp: Date

var encryptedNotes: String
    
var encryptedLatitude: String

var encryptedLongitude: String

var observingConditions: String
}
