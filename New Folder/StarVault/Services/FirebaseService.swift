//
//  FirebaseService.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import Foundation
import FirebaseFirestore
import FirebaseAuth

class FirebaseService {

static let shared = FirebaseService()

private let db = Firestore.firestore()

private init() {}

// Save Observation
func saveObservation(
observation: Observation,
completion: @escaping (Error?) -> Void
) {

guard let uid = Auth.auth().currentUser?.uid else {
return
}

do {

try db.collection("users")
.document(uid)
.collection("observations")
.document(observation.id)
.setData(from: observation) { error in

completion(error)
}

} catch {

completion(error)
}
}

// Load Observations
func fetchObservations(
completion: @escaping ([Observation]) -> Void
) {

guard let uid = Auth.auth().currentUser?.uid else {
completion([])
return
}

db.collection("users")
.document(uid)
.collection("observations")
.getDocuments { snapshot, error in

guard let documents = snapshot?.documents else {
completion([])
return
}

let observations = documents.compactMap {
try? $0.data(as: Observation.self)
}

completion(observations)
}
}

// Delete Observation
func deleteObservation(
observationId: String,
completion: @escaping (Error?) -> Void
) {

guard let uid = Auth.auth().currentUser?.uid else {
return
}

db.collection("users")
.document(uid)
.collection("observations")
.document(observationId)
.delete { error in

completion(error)
}
}
}
