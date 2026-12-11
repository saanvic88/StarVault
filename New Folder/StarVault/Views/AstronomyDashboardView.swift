//
//  AstronomyDashboardView.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI

struct AstronomyDashboardView: View {

@StateObject var vm =
AstronomyViewModel()

var body: some View {

ZStack {

SpaceBackground()

ScrollView {

VStack(spacing: 20) {

Text("Astronomy Dashboard")
.font(.largeTitle)
.bold()
.foregroundColor(.white)

QuickStatCard(
title: "Moon Phase",
value: vm.moonPhase,
icon: "moon.stars.fill"
)

QuickStatCard(
title: "Dark Sky Rating",
value: "Excellent",
icon: "star.fill"
)

QuickStatCard(
title: "Best Viewing",
value: "Saturn 9:15 PM",
icon: "telescope"
)
}
.padding()
}
}
.onAppear {

vm.fetchMoonData()
}
}
}
