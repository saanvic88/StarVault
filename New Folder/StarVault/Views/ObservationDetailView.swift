//
//  ObservationDetailView.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI

struct ObservationDetailView: View {

let observation: Observation

var body: some View {

ZStack {

SpaceBackground()

VStack(spacing: 25) {

Text(observation.targetObject)
.font(.largeTitle)
.bold()
.foregroundColor(.white)

VStack(alignment: .leading, spacing: 15) {

Text("Observation Notes")
.font(.headline)

Text(observation.encryptedNotes)

Divider()

Text("Conditions")

Text(observation.observingConditions)

}
.padding()
.background(Color.white)
.cornerRadius(20)

Spacer()
}
.padding()
}
.navigationTitle("Details")
}
}
