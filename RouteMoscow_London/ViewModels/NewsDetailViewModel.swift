//
//  NewsDetailViewModel.swift
//  RouteMoscow_London
//
//  Created by Софья Тащян on 28.10.2025.
//

import Foundation

class NewsDetailViewModel: ObservableObject {
    let article: News
    init(article: News) {
        self.article = article
    }
}
