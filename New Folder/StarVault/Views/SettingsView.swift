//
//  SettingsView.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI

struct SettingsView: View {

var body: some View {

Form {

Section("Security") {

Label(
"AES-GCM Encryption",
systemImage: "lock.fill"
)

Label(
"Biometric Authentication",
systemImage: "faceid"
)

Label(
"Firebase Protected",
systemImage: "shield.fill"
)
}

Section("Application") {

Text("StarVault")

Text("Version 1.0")
}
}
.navigationTitle("Settings")
}
}
