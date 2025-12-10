//
//  HomeViewModel.swift
//  WeatherMap
//
//  Created by Tes on 10/12/2025.
//

import Foundation

struct WeatherViewData {
    let city: String
    let description: String
    let temperatureText: String
}

final class HomeViewModel {
    
    // Dependencies
    private let weatherService: WeatherService
    private let favoriteStore: FavoriteCityStore
    
    // Outputs
    var onWeatherLoaded: ((WeatherViewData) -> Void)?
    var onError: ((String) -> Void)?
    var onLoadingChanged: ((Bool) -> Void)?
    var onFavoriteLoaded: ((String) -> Void)?
    
    // State
    private(set) var lastWeather: WeatherViewData?
    
    init(weatherService: WeatherService,
         favoriteStore: FavoriteCityStore) {
        self.weatherService = weatherService
        self.favoriteStore = favoriteStore
    }
    
    func loadFavoriteCity() {
        if let favorite = favoriteStore.loadFavorite() {
            onFavoriteLoaded?(favorite)
        }
    }
    
    func searchWeather(for city: String) {
        guard !city.trimmingCharacters(in: .whitespaces).isEmpty else {
            onError?("Please enter a city name.")
            return
        }

        onLoadingChanged?(true)

        weatherService.fetchWeather(for: city) { [weak self] result in
            guard let self = self else { return }

            DispatchQueue.main.async {
                self.onLoadingChanged?(false)

                switch result {
                case .success(let response):
                    print("See response gotten \(response)")
                    let desc = response.weather.first?.description ?? "No description"
                    let temp = response.main.temp
                    let viewData = WeatherViewData(
                        city: response.name,
                        description: desc.capitalized,
                        temperatureText: String(format: "%.1f°C", temp)
                    )
                    self.lastWeather = viewData
                    self.onWeatherLoaded?(viewData)

                case .failure:
                    self.onError?("Could not load weather. Please try again.")
                }
            }
        }
    }
    
    func saveFavorite(city: String) {
        guard !city.trimmingCharacters(in: .whitespaces).isEmpty else {
            onError?("Cannot save empty city.")
            return
        }
        favoriteStore.saveFavorite(city: city)
    }
}
