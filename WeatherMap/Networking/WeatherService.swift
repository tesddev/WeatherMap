//
//  WeatherService.swift
//  WeatherMap
//
//  Created by Tes on 10/12/2025.
//

import Foundation

protocol WeatherService {
    func fetchWeather(for city: String,
                      completion: @escaping (Result<WeatherResponse, Error>) -> Void)
}

final class OpenWeatherService: WeatherService {
    private let session: URLSession
    private let apiKey: String
    
    init(session: URLSession = .shared, apiKey: String) {
        self.session = session
        self.apiKey = apiKey
    }
    
    func fetchWeather(for city: String,
                      completion: @escaping (Result<WeatherResponse, Error>) -> Void) {
        // Encode city for URL
        guard let cityEncoded = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else {
            completion(.failure(NSError(domain: "InvalidCity", code: 0)))
            return
        }
        
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(cityEncoded)&appid=\(apiKey)&units=metric"
                
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "InvalidURL", code: 0)))
            return
        }
        
        let task = session.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "NoData", code: 0)))
                return
            }
            
            do {
                let decoded = try JSONDecoder().decode(WeatherResponse.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(error))
            }
        }
        
        task.resume()
    }
}
