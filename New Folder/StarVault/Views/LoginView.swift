//
//  LoginView.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI
 
struct LoginView: View {
 
@State private var email = ""
@State private var password = ""
 
var body: some View {
 
NavigationStack {
 
ZStack {
 
SpaceBackground()
 
VStack(spacing: 25) {
 
Spacer()
 
Image(systemName: "moon.stars.fill")
.font(.system(size: 90))
.foregroundColor(.yellow)
 
Text("StarVault")
.font(.system(size: 42))
.fontWeight(.bold)
.foregroundColor(.white)
 
Text("Secure Stargazing Planner & Encrypted Observation Vault")
.foregroundColor(.white.opacity(0.85))
.multilineTextAlignment(.center)
.padding(.horizontal)
 
VStack(spacing: 15) {
 
TextField("Email", text: $email)
.padding()
.background(Color.white)
.cornerRadius(15)
.textInputAutocapitalization(.never)
 
SecureField("Password", text: $password)
.padding()
.background(Color.white)
.cornerRadius(15)
}
.padding(.horizontal)
 
NavigationLink {
 
HomeView()
 
} label: {
 
Text("Sign In")
.fontWeight(.bold)
.foregroundColor(.white)
.frame(maxWidth: .infinity)
.padding()
.background(Color.indigo)
.cornerRadius(15)
}
.padding(.horizontal)
 
Button {
 
print("Create Account Pressed")
 
} label: {
 
Text("Create Account")
.fontWeight(.bold)
.foregroundColor(.white)
.frame(maxWidth: .infinity)
.padding()
.background(Color.green)
.cornerRadius(15)
}
.padding(.horizontal)
 
VStack(spacing: 10) {
 
Label(
"AES-GCM Encryption",
systemImage: "lock.shield.fill"
)
 
Label(
"Face ID Protected Vault",
systemImage: "faceid"
)
 
Label(
"Firebase Authentication Ready",
systemImage: "checkmark.shield.fill"
)
}
.foregroundColor(.white)
 
Spacer()
}
.padding()
}
}
}
}
 
#Preview {
LoginView()
}
