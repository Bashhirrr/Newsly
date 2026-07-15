//
//  ArticleModel.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 13/03/2026.
//

// Article.swift

import UIKit

// MARK: - Category Enum
// Each case matches your category buttons
enum NewsCategory: String, CaseIterable, Codable {
    case forYou       = "For You"
    case technology   = "Technology"
    case business     = "Business"
    case politics     = "Politics"
    case entertainment = "Entertainment"
    case health       = "Health"
    case science      = "Science"
    case travel       = "Travel"
}


// MARK: - Author Model
struct Author: Codable {
    let name: String
    let avatarName: String      // image asset name
    let beat: String            // e.g. "Technology & AI"
}

// MARK: - Article Body Block
// An article body is made of blocks — paragraphs, quotes, subheadings, images
enum ArticleBlock: Codable {
    case paragraph(String)
    case pullQuote(String)
    case subheading(String)
    case imageWithCaption(imageName: String, caption: String)
}

// MARK: - Expanded Article Model
struct Article: Codable {
    let id: UUID
    let source: String
    let title: String
    let preview: String
    let category: NewsCategory
    let readTime: String
    let timeLine: Int
    let imageName: String
    var isBookmarked: Bool
    
    // Full article content
    let author: Author
    let body: [ArticleBlock]
    
    var timeAgoText: String { "\(timeLine)h ago" }
}

// MARK: - Notification Model
struct AppNotification: Codable {
    let id: UUID
    let articleTitle: String
    let source: String
    let date: Date
    var isRead: Bool
    let category: NewsCategory
    let imageName: String
    
    var timeAgoText: String {
            let seconds = Date().timeIntervalSince(date)
            let minutes = Int(seconds / 60)
            let hours = Int(seconds / 3600)
            let days = Int(seconds / 86400)
            
            if minutes < 60 { return "\(minutes)m ago" }
            if hours < 24   { return "\(hours)h ago" }
            return "\(days)d ago"
        }
}

// MARK: - User Model
struct AppUser {
    var name: String
    var email: String
    var avatarName: String
    var articlesRead: Int
    var bookmarksCount: Int
    var categoriesFollowed: Int
    var isPremium: Bool
}

// MARK: - Recent Search Model
struct RecentSearch {
    let id: UUID
    let query: String
}
