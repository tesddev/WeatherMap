//
//  FavoriteCityStore.swift
//  WeatherMap
//
//  Created by Tes on 10/12/2025.
//

import Foundation

protocol FavoriteCityStore {
    func saveFavorite(city: String)
    func loadFavorite() -> String?
}

final class UserDefaultsFavoriteCityStore: FavoriteCityStore {
    private let key = "favorite_city"
    private let defaults: UserDefaults
    
    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }
    
    func saveFavorite(city: String) {
        defaults.set(city, forKey: key)
    }
    
    func loadFavorite() -> String? {
        defaults.string(forKey: key)
    }
}
