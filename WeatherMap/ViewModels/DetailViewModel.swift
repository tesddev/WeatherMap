//
//  DetailViewModel.swift
//  WeatherMap
//
//  Created by Tes on 10/12/2025.
//

import Foundation

final class DetailViewModel {
    let city: String
    let description: String
    let temperatureText: String
    
    init(weatherViewData: WeatherViewData) {
        self.city = weatherViewData.city
        self.description = weatherViewData.description
        self.temperatureText = weatherViewData.temperatureText
    }
}
