//
//  StarButton.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI

struct StarButton: ButtonStyle {

func makeBody(configuration: Configuration) -> some View {

configuration.label
.foregroundColor(.white)
.padding()
.background(Color.indigo)
.cornerRadius(15)
.opacity(configuration.isPressed ? 0.8 : 1.0)
}
}
