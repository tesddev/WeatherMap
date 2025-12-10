//
//  WeatherServiceMock.swift
//  WeatherMapTests
//
//  Created by Tes on 10/12/2025.
//

import Foundation
@testable import WeatherMap

final class WeatherServiceMock: WeatherService {
    var resultToReturn: Result<WeatherResponse, Error>?
    private(set) var lastCity: String?
    
    func fetchWeather(for city: String,
                      completion: @escaping (Result<WeatherResponse, Error>) -> Void) {
        lastCity = city
        if let result = resultToReturn {
            completion(result)
        }
    }
}

final class FavoriteCityStoreMock: FavoriteCityStore {
    var storedCity: String?
    
    func saveFavorite(city: String) {
        storedCity = city
    }
    
    func loadFavorite() -> String? {
        storedCity
    }
}
