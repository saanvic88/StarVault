//
//  AstronomyAPIService.swift
//  StarVault
//
//  Created by Neshar on 12/5/26.
//

import Foundation

class AstronomyAPIService {

static let shared = AstronomyAPIService()

private init() {}

func getMoonPhase(
completion: @escaping(Result<String,Error>) -> Void
) {

completion(.success("Waxing Crescent"))
}
}
