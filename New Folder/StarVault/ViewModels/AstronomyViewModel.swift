//
//  AstronomyViewModel.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import SwiftUI
import Combine

class AstronomyViewModel: ObservableObject {

@Published var moonPhase = ""

func fetchMoonData() {

AstronomyAPIService.shared.getMoonPhase {

result in

DispatchQueue.main.async {

switch result {

case .success(let phase):

self.moonPhase = phase

case .failure(let error):
print(error.localizedDescription)
}
}
}
}
}
