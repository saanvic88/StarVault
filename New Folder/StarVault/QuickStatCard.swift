//
//  QuickStatCard.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI

struct QuickStatCard: View {

let title: String
let value: String
let icon: String

var body: some View {

HStack(spacing: 20) {

Image(systemName: icon)
.font(.largeTitle)
.foregroundColor(.yellow)

VStack(alignment: .leading) {

Text(title)
.font(.headline)

Text(value)
.font(.title3)
.fontWeight(.semibold)
}

Spacer()
}
.padding()
.background(Color.white)
.cornerRadius(20)
.shadow(radius: 10)
}
}
