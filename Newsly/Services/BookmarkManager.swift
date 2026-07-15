//
//  BookmarkManager.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 26/03/2026.
//

import UIKit

class BookmarkManager {
    static let shared = BookmarkManager()
    private let key = "savedArticles"
    
    func save(_ article: Article) {
        var articles = fetchAll()
        guard !articles.contains(where: { $0.id == article.id }) else { return }
        articles.append(article)
        encode(articles)
    }
    
    func remove(_ article: Article) {
        var articles = fetchAll()
        articles.removeAll { $0.id == article.id }
        encode(articles)
    }
    
    func fetchAll() -> [Article] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let articles = try? JSONDecoder().decode([Article].self, from: data)
        else { return [] }
        return articles
    }
    
    func isBookmarked(_ article: Article) -> Bool {
        fetchAll().contains(where: { $0.id == article.id })
    }

    func clear() {
        UserDefaults.standard.removeObject(forKey: key)
    }
    
    private func encode(_ articles: [Article]) {
        let data = try? JSONEncoder().encode(articles)
        UserDefaults.standard.set(data, forKey: key)
    }
}
