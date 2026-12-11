//
//  BiometricService.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import LocalAuthentication

class BiometricService {

static let shared = BiometricService()

func authenticate(
completion:@escaping(Bool)->Void
) {

let context = LAContext()

var error: NSError?

if context.canEvaluatePolicy(
.deviceOwnerAuthenticationWithBiometrics,
error: &error
) {

context.evaluatePolicy(
.deviceOwnerAuthenticationWithBiometrics,
localizedReason: "Unlock StarVault"
) { success, _ in

completion(success)
}
}
}
}
