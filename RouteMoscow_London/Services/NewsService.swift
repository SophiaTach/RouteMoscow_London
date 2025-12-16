//
//  NewsService.swift
//  RouteMoscow_London pub_e01cbe4a9abd4599a0cff0b12554eab7
//
//  Created by Софья Тащян on 28.10.2025.
//

import Foundation

class NewsService {
    private let apiKey = "pub_e01cbe4a9abd4599a0cff0b12554eab7"
    
    func fetchNews(for country: String, completion: @escaping ([News]) -> Void) {
        guard let url = URL(string: "https://newsdata.io/api/1/news?apikey=\(apiKey)&country=\(country)") else {
            completion([])
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                print("Network error:", error ?? "unknown error")
                DispatchQueue.main.async { completion([]) }
                return
            }
            
            do {
                let newsResponse = try JSONDecoder().decode(NewsResponse.self, from: data)
                DispatchQueue.main.async { completion(newsResponse.results ?? []) }
            } catch {
                print("Decoding error:", error)
                DispatchQueue.main.async { completion([]) }
            }
        }.resume()
    }
}
