//
//  NewsDetailView.swift
//  RouteMoscow_London
//
//  Created by Софья Тащян on 28.10.2025.
//

import SwiftUI

struct NewsDetailView: View {
    let news: News
    
    var body: some View {
        VStack {
            Text(news.title ?? "No title available")
                .font(.title2)
                .padding()
            Link("Open in browser", destination: URL(string: news.link!)!)
                .padding()
        }
    }
}

