//
//  Weather.swift
//  RouteMoscow_London
//
//  Created by Софья Тащян on 28.10.2025.
//


import Foundation

struct Weather: Decodable {
    let temp: Double
    let description: String

    enum CodingKeys: String, CodingKey {
        case main
        case weather
    }

    enum MainKeys: String, CodingKey {
        case temp
    }

    enum WeatherArrayKeys: String, CodingKey {
        case description
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let mainContainer = try container.nestedContainer(keyedBy: MainKeys.self, forKey: .main)
        temp = try mainContainer.decode(Double.self, forKey: .temp)
        
        var weatherArray = try container.nestedUnkeyedContainer(forKey: .weather)
        let weatherContainer = try weatherArray.nestedContainer(keyedBy: WeatherArrayKeys.self)
        description = try weatherContainer.decode(String.self, forKey: .description)
    }
}
