//
//  WeatherService.swift
//  RouteMoscow_London 21517e889489a2fdf97d8e0f29550d56
//
//  Created by Софья Тащян on 28.10.2025.
//

import Foundation

class WeatherService {
    private let apiKey = "21517e889489a2fdf97d8e0f29550d56"
    
    func fetchWeather(for city: String, completion: @escaping (Weather?) -> Void) {
        guard let cityEncoded = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://api.openweathermap.org/data/2.5/weather?q=\(cityEncoded)&appid=\(apiKey)&units=metric") else {
            completion(nil)
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                print("Network error:", error ?? "unknown error")
                DispatchQueue.main.async { completion(nil) }
                return
            }
            
            do {
                let weather = try JSONDecoder().decode(Weather.self, from: data)
                DispatchQueue.main.async { completion(weather) }
            } catch {
                print("Decoding error:", error)
                DispatchQueue.main.async { completion(nil) }
            }
        }.resume()
    }
}


