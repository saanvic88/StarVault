//
//  ObservationListView.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI

struct ObservationListView: View {

@EnvironmentObject var vm:
ObservationViewModel

var body: some View {

ZStack {

SpaceBackground()

List {

ForEach(vm.observations) {

observation in

NavigationLink {

ObservationDetailView(
observation: observation
)

} label: {

VStack(alignment: .leading) {

Text(
observation.targetObject
)
.font(.headline)

Text(
observation.timestamp.formatted()
)
.font(.caption)
}
}
}
}
.scrollContentBackground(.hidden)
}
.navigationTitle("Observations")
}
}
