//
//  WeatherResponse.swift
//  WeatherMap
//
//  Created by Tes on 10/12/2025.
//

import Foundation

struct WeatherResponse: Codable {
    struct Main: Codable {
        let temp: Double
    }
    
    struct Weather: Codable {
        let description: String
    }
    
    let name: String
    let main: Main
    let weather: [Weather]
}
