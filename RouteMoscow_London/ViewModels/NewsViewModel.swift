//
//  NewsViewModel.swift
//  RouteMoscow_London
//
//  Created by Софья Тащян on 28.10.2025.
//

import SwiftUI

class NewsViewModel: ObservableObject {
    @Published var news: [News] = []
    private let newsService = NewsService()
    
    func fetchNews(for country: String) {
        newsService.fetchNews(for: country) { news in
            self.news = news
        }
    }
}
