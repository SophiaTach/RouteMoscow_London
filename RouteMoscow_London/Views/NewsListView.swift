//
//  NewsListView.swift
//  RouteMoscow_London
//
//  Created by Софья Тащян on 28.10.2025.
//

import SwiftUI

struct NewsListView: View {
    @StateObject private var viewModel = NewsViewModel()
    let country: String
    
    var body: some View {
        List(viewModel.news) { article in
            NavigationLink(destination: NewsDetailView(news: article)) {
                Text(article.title ?? "No title")
            }
        }
        .onAppear { viewModel.fetchNews(for: country) }
        .navigationTitle("News")
    }
}

