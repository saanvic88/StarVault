//
//  AddObservationView.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI

struct AddObservationView: View {

@EnvironmentObject var vm:
ObservationViewModel

@State private var object = ""

@State private var notes = ""

@State private var conditions = ""

@State private var saved = false

var body: some View {

Form {

Section("Celestial Object") {

TextField(
"Planet, Star, Galaxy",
text: $object
)
}

Section("Observation Notes") {

TextField(
"Describe observation",
text: $notes,
axis: .vertical
)
}

Section("Conditions") {

TextField(
"Clear, Cloudy...",
text: $conditions
)
}

Button {

vm.addObservation(

targetObject: object,

notes: notes,

conditions: conditions
)

saved = true

object = ""

notes = ""

conditions = ""

} label: {

Text(
"Save Secure Observation"
)
}

if saved {

Label(
"Observation Saved",
systemImage:
"checkmark.circle.fill"
)
.foregroundColor(.green)
}
}
.navigationTitle(
"New Observation"
)
}
}
 
