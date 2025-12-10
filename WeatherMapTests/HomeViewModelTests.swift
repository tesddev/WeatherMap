//
//  HomeViewModelTests.swift
//  WeatherMapTests
//
//  Created by Tes on 10/12/2025.
//

import Foundation
import XCTest
@testable import WeatherMap

final class HomeViewModelTests: XCTestCase {
    
    func test_searchWeather_success_updatesLastWeather() {
        let mockService = WeatherServiceMock()
        let mockStore = FavoriteCityStoreMock()
        
        let response = WeatherResponse(
            name: "London",
            main: .init(temp: 20.0),
            weather: [.init(description: "clear sky")]
        )
        mockService.resultToReturn = .success(response)
        
        let viewModel = HomeViewModel(weatherService: mockService,
                                      favoriteStore: mockStore)
        
        let expectationLoaded = expectation(description: "Weather loaded")
        
        viewModel.onWeatherLoaded = { data in
            XCTAssertEqual(data.city, "London")
            XCTAssertEqual(data.temperatureText, "20.0°C")
            expectationLoaded.fulfill()
        }
        
        viewModel.searchWeather(for: "London")
        
        wait(for: [expectationLoaded], timeout: 1.0)
    }
    
    func test_saveFavorite_savesToStore() {
        let mockService = WeatherServiceMock()
        let mockStore = FavoriteCityStoreMock()
        
        let viewModel = HomeViewModel(weatherService: mockService,
                                      favoriteStore: mockStore)
        
        viewModel.saveFavorite(city: "Paris")
        
        XCTAssertEqual(mockStore.storedCity, "Paris")
    }
    
    func test_searchWeather_emptyCity_showsError() {
        let mockService = WeatherServiceMock()
        let mockStore = FavoriteCityStoreMock()
        
        let viewModel = HomeViewModel(weatherService: mockService,
                                      favoriteStore: mockStore)
        
        var capturedError: String?
        viewModel.onError = { message in
            capturedError = message
        }
        
        viewModel.searchWeather(for: "")
        
        XCTAssertEqual(capturedError, "Please enter a city name.")
    }
}
