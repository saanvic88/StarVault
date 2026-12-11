//
//  ObservationViewModel.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import Foundation
import Combine

class ObservationViewModel: ObservableObject {

@Published var observations: [Observation] = [

Observation(
id: "1",
targetObject: "Saturn",
timestamp: Date(),
encryptedNotes: "Excellent ring visibility",
encryptedLatitude: "40.50",
encryptedLongitude: "-74.40",
observingConditions: "Clear"
),

Observation(
id: "2",
targetObject: "Jupiter",
timestamp: Date(),
encryptedNotes: "Four moons visible",
encryptedLatitude: "40.20",
encryptedLongitude: "-74.10",
observingConditions: "Excellent"
)
]

func addObservation(
targetObject: String,
notes: String,
conditions: String
) {

let newObservation = Observation(

id: UUID().uuidString,

targetObject: targetObject,

timestamp: Date(),

encryptedNotes: notes,

encryptedLatitude: "Encrypted",

encryptedLongitude: "Encrypted",

observingConditions: conditions
)

observations.append(newObservation)
}
}
