//
//  CityListViewModel.swift
//  RouteMoscow_London
//
//  Created by Софья Тащян on 28.10.2025.
//

import SwiftUI

class CityListViewModel: ObservableObject {
    @Published var cities: [City] = [
        City(name: "Moscow", country: "RU"),
        City(name: "Saint Petersburg", country: "RU"),
        City(name: "London", country: "GB"),
        City(name: "Manchester", country: "GB")
    ]
    
    @Published var weatherData: [String: Weather] = [:]
    private let weatherService = WeatherService()
    
    func fetchWeather(for city: City) {
        weatherService.fetchWeather(for: city.name) { [weak self] weather in
            guard let self = self, let weather = weather else { return }
            self.weatherData[city.name] = weather
        }
    }
    
    func fetchAllWeather() {
        for city in cities {
            fetchWeather(for: city)
        }
    }
}

