//
//  VaultViewModel.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI
import Combine

class VaultViewModel: ObservableObject {

@Published var unlocked = false

func unlockVault() {

BiometricService.shared.authenticate { success in

DispatchQueue.main.async {
self.unlocked = success
}
}
}
}
