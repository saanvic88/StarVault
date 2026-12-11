//
//  StarVaultApp.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI
 
@main
struct StarVaultApp: App {
 
@StateObject var observationVM =
ObservationViewModel()
 
var body: some Scene {
 
WindowGroup {
 
LoginView()
.environmentObject(observationVM)
}
}
}
