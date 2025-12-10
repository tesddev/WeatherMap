//
//  SplashViewModel.swift
//  WeatherMap
//
//  Created by Tes on 10/12/2025.
//

import Foundation

final class SplashViewModel {
    var onFinish: (() -> Void)?
    
    func start() {
        // Simulate loading work / branding delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.onFinish?()
        }
    }
}
