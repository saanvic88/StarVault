//
//  HomeView.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI

struct HomeView: View {

var body: some View {

ZStack {

SpaceBackground()

ScrollView {

VStack(spacing: 20) {

Text("Tonight's Sky")
.font(.largeTitle)
.bold()
.foregroundColor(.white)

QuickStatCard(
title: "Moon Phase",
value: "Waxing Crescent",
icon: "moon.stars.fill"
)

QuickStatCard(
title: "Visible Planets",
value: "Jupiter • Saturn",
icon: "sparkles"
)

NavigationLink {

AstronomyDashboardView()

} label: {

Text("Astronomy Dashboard")
}
.buttonStyle(StarButton())

NavigationLink {

VaultView()

} label: {

Text("Encrypted Vault")
}
.buttonStyle(StarButton())

NavigationLink {

AddObservationView()

} label: {

Text("New Observation")
}
.buttonStyle(StarButton())

NavigationLink {

SettingsView()

} label: {

Text("Settings")
}
.buttonStyle(StarButton())
}
.padding()
}
}
}
}
