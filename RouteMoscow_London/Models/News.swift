//
//  News.swift
//  RouteMoscow_London
//
//  Created by Софья Тащян on 28.10.2025.
//

import Foundation
struct NewsResponse: Codable {
    let status: String
    let totalResults: Int?
    let results: [News]?
}

struct News: Codable, Identifiable {
    let id = UUID()
    let title: String?
    let description: String?
    let link: String?
    let image_url: String?
    let pubDate: String?
    let source_id: String?
    let category: [String]?
    
    private enum CodingKeys: String, CodingKey {
        case title, description, link, image_url, pubDate, source_id, category
    }
}
