//
//  CityRowView.swift
//  RouteMoscow_London
//
//  Created by Софья Тащян on 29.10.2025.
//

import SwiftUI

struct CityRowView: View {
    let city: City
    let weather: Weather?
    let onTap: () -> Void
    
    var body: some View {
        AnimatedCell {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(city.name)
                        .font(.headline)
                    
                    if let weather = weather {
                        Text("\(Int(weather.temp))°C, \(weather.description.capitalized)")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    } else {
                        Text("Loading...")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }
                Spacer()
            }
            .padding(.vertical, 8)
        } onTap: {
            onTap()
        }
    }
}
