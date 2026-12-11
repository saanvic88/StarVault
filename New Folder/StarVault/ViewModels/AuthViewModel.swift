//
//  AuthViewModel.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import Foundation
import FirebaseAuth
import Combine

class AuthViewModel: ObservableObject {

@Published var user =
Auth.auth().currentUser

@Published var errorMessage = ""

func signIn(
email: String,
password: String
) {

Auth.auth().signIn(
withEmail: email,
password: password
) { result, error in

DispatchQueue.main.async {

if let error = error {

self.errorMessage =
error.localizedDescription

} else {

self.user =
result?.user
}
}
}
}

func createAccount(
email: String,
password: String
) {

Auth.auth().createUser(
withEmail: email,
password: password
) { result, error in

DispatchQueue.main.async {

if let error = error {

self.errorMessage =
error.localizedDescription

} else {

self.user =
result?.user
}
}
}
}

func logout() {

try? Auth.auth().signOut()

user = nil
}
}
