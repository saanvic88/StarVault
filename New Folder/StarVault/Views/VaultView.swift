//
//  VaultView.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI

struct VaultView: View {

@StateObject var vm = VaultViewModel()

var body: some View {

ZStack {

SpaceBackground()

VStack(spacing: 25) {

Image(systemName: "lock.shield.fill")
.font(.system(size: 75))
.foregroundColor(.yellow)

Text("Encrypted Observation Vault")
.font(.title)
.bold()
.foregroundColor(.white)

Text("Protected with Face ID and AES-GCM Encryption")
.foregroundColor(.white.opacity(0.8))
.multilineTextAlignment(.center)

if vm.unlocked {

NavigationLink(destination: ObservationListView()) {

Text("View Observations")
.frame(maxWidth: .infinity)
.padding()
.background(Color.green)
.foregroundColor(.white)
.cornerRadius(15)
}

NavigationLink(destination: DarkSkyLocationListView()) {

Text("Dark Sky Locations")
.frame(maxWidth: .infinity)
.padding()
.background(Color.blue)
.foregroundColor(.white)
.cornerRadius(15)
}

} else {

Button {

vm.unlockVault()

} label: {

Text("Unlock With Face ID")
.frame(maxWidth: .infinity)
.padding()
.background(Color.indigo)
.foregroundColor(.white)
.cornerRadius(15)
}
}

Spacer()
}
.padding()
}
.navigationTitle("Vault")
}
}
