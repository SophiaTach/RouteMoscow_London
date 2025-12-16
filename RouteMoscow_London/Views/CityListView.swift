//
//  CityListView.swift
//  RouteMoscow_London
//
//  Created by Софья Тащян on 28.10.2025.
//

import SwiftUI

struct CityListView: View {
    @StateObject private var viewModel = CityListViewModel()
    @State private var selectedCity: City?

    var body: some View {
        NavigationStack {
            List(viewModel.cities) { city in
                CityRowView(
                    city: city,
                    weather: viewModel.weatherData[city.name]
                ) {
                    selectedCity = city
                }
                .navigationDestination(
                    isPresented: Binding(
                        get: { selectedCity == city },
                        set: { newValue in
                            if !newValue { selectedCity = nil }
                        }
                    )
                ) {
                    if let country = selectedCity?.country {
                        NewsListView(country: country)
                    }
                }
            }
            .navigationTitle("Cities")
            .onAppear {
                viewModel.fetchAllWeather()
            }
        }
    }
}
