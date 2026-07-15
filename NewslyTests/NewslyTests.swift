//
//  NewslyTests.swift
//  NewslyTests
//

import XCTest
@testable import Newsly

final class NewslyTests: XCTestCase {
    override func tearDown() {
        BookmarkManager.shared.clear()
        super.tearDown()
    }

    func testSearchTreatsArtificialIntelligenceAsAI() {
        let results = MockData.search(query: "Artificial Intelligence")
        XCTAssertFalse(results.isEmpty)
        XCTAssertTrue(results.contains { $0.title.localizedCaseInsensitiveContains("AI") })
    }

    func testCategoryFilteringExcludesOtherCategories() {
        let technologyArticles = MockData.articles(for: .technology)
        XCTAssertFalse(technologyArticles.isEmpty)
        XCTAssertTrue(technologyArticles.allSatisfy { $0.category == .technology })
    }

    func testBookmarkManagerPersistsSavedArticle() {
        let article = MockData.articles[0]
        BookmarkManager.shared.save(article)

        XCTAssertTrue(BookmarkManager.shared.isBookmarked(article))
        XCTAssertEqual(BookmarkManager.shared.fetchAll().first?.id, article.id)
    }
}
