//
//  SpaceBackground.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI

struct SpaceBackground: View {

var body: some View {

ZStack {

LinearGradient(
colors: [
Color.black,
Color.indigo,
Color.purple
],
startPoint: .topLeading,
endPoint: .bottomTrailing
)

ForEach(0..<50, id: \.self) { _ in

Circle()
.fill(.white)
.frame(width: 2, height: 2)
.offset(
x: CGFloat.random(in: -200...200),
y: CGFloat.random(in: -400...400)
)
}
}
.ignoresSafeArea()
}
}
