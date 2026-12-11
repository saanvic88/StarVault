//
//  DarkSkyLocation.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI

struct DarkSkyLocationListView: View {

let locations = [

"Cherry Springs State Park",

"Jenny Jump State Forest",

"Wharton State Forest",

"Spruce Knob Observatory"
]

var body: some View {

ZStack {

SpaceBackground()

List {

ForEach(locations, id: \.self) {

location in

HStack {

Image(systemName: "lock.fill")
.foregroundColor(.purple)

Text(location)
}
}
}
.scrollContentBackground(.hidden)
}
.navigationTitle("Dark Sky Vault")
}
}
