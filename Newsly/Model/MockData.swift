//
//  MockData.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 13/03/2026.
//

// MockData.swift

// MARK: - MockData
import Foundation

struct MockData {
    
    // MARK: - Current User
    static let currentUser = AppUser(
        name: "Alex Johnson",
        email: "alex.johnson@email.com",
        avatarName: "avatar_placeholder",
        articlesRead: 142,
        bookmarksCount: 4,
        categoriesFollowed: 5,
        isPremium: true
    )
    
    // MARK: - Recent Searches
    static let recentSearches: [RecentSearch] = [
        RecentSearch(id: UUID(), query: "Global Economy"),
        RecentSearch(id: UUID(), query: "Tech Trends"),
        RecentSearch(id: UUID(), query: "Climate Change")
    ]
    
    // MARK: - Notifications
    static let notifications: [AppNotification] = [
        AppNotification(
            id: UUID(),
            articleTitle: "The Future of Generative AI in 2024",
            source: "TechCrunch",
            date: Date().addingTimeInterval(-60 * 2),      // 2 mins ago
            isRead: false,
            category: .technology,
            imageName: "AI_visualization"
        ),
        AppNotification(
            id: UUID(),
            articleTitle: "Global Markets Reach Record Highs",
            source: "BBC News",
            date: Date().addingTimeInterval(-60 * 14),     // 14 mins ago
            isRead: false,
            category: .business,
            imageName: "Stock_market_charts"
        ),
        AppNotification(
            id: UUID(),
            articleTitle: "New breakthrough in renewable energy storage",
            source: "Science Daily",
            date: Date().addingTimeInterval(-3600),        // 1 hour ago
            isRead: true,
            category: .science,
            imageName: "News breakthrough"
        ),
        AppNotification(
            id: UUID(),
            articleTitle: "Championship Finals: Underdog team secures victory",
            source: "ESPN",
            date: Date().addingTimeInterval(-86400),       // yesterday
            isRead: true,
            category: .science,
            imageName: "News breakthrough"
        ),
        AppNotification(
            id: UUID(),
            articleTitle: "Health trends: Why the 10,000 steps rule might be outdated",
            source: "HealthLine",
            date: Date().addingTimeInterval(-86400 * 2),   // 2 days ago
            isRead: true,
            category: .health,
            imageName: "Health Trend"
        ),
        AppNotification(
            id: UUID(),
            articleTitle: "The Future of Generative AI in 2024",
            source: "TechCrunch",
            date: Date().addingTimeInterval(-60 * 2),      // 2 mins ago
            isRead: false,
            category: .technology,
            imageName: "AI_visualization"
        ),
        AppNotification(
            id: UUID(),
            articleTitle: "Global Markets Reach Record Highs",
            source: "BBC News",
            date: Date().addingTimeInterval(-60 * 14),     // 14 mins ago
            isRead: false,
            category: .business,
            imageName: "Stock_market_charts"
        ),
        AppNotification(
            id: UUID(),
            articleTitle: "New breakthrough in renewable energy storage",
            source: "Science Daily",
            date: Date().addingTimeInterval(-3600),        // 1 hour ago
            isRead: true,
            category: .science,
            imageName: "News breakthrough"
        ),
        AppNotification(
            id: UUID(),
            articleTitle: "Championship Finals: Underdog team secures victory",
            source: "ESPN",
            date: Date().addingTimeInterval(-86400),       // yesterday
            isRead: true,
            category: .science,
            imageName: "News breakthrough"
        ),
        AppNotification(
            id: UUID(),
            articleTitle: "Health trends: Why the 10,000 steps rule might be outdated",
            source: "HealthLine",
            date: Date().addingTimeInterval(-86400 * 2),   // 2 days ago
            isRead: true,
            category: .health,
            imageName: "Health Trend"
        )
    ]
    
    // MARK: - Articles
    static let articles: [Article] = [
        
        // ── TECHNOLOGY ──────────────────────────────
        
        Article(
            id: UUID(),
            source: "TechCrunch",
            title: "The Future of Generative AI in 2024: Beyond the Hype",
            preview: "Researchers reach a new milestone in error correction, bringing us closer to stable quantum computing systems.",
            category: .technology,
            readTime: "8 min read",
            timeLine: 2,
            imageName: "AI_visualization",
            isBookmarked: false,
            author: Author(
                name: "Maya Thompson",
                avatarName: "avatar_placeholder",
                beat: "Technology & AI"
            ),
            body: [
                .paragraph("Artificial intelligence has moved far beyond the chatbot era. In 2024, the real story isn't about flashy demos — it's about the infrastructure quietly being built underneath every major industry."),
                .paragraph("From autonomous supply chains to AI-assisted drug discovery, the technology is embedding itself into the fabric of how the world operates. The hype cycle is giving way to something more durable: actual utility."),
                .pullQuote("The buildings of the future won't just house people; they will breathe with them, adapting to the environment like living organisms."),
                .subheading("Where the Real Investment Is Going"),
                .paragraph("Venture capital data from Q1 2024 shows a decisive shift away from consumer-facing AI apps toward infrastructure plays — the picks and shovels of the AI gold rush. Compute, data pipelines, and model evaluation tooling are attracting the largest rounds."),
                .imageWithCaption(imageName: "AI_visualization", caption: "Neural network visualisation at a research lab in San Francisco."),
                .paragraph("This shift matters because it signals maturity. When investors stop chasing demos and start funding plumbing, an industry is growing up. The question now is not whether AI will transform industries, but how fast and at whose expense.")
            ]
        ),
        
        Article(
            id: UUID(),
            source: "Wired",
            title: "New Smartphone Battery Tech Could Double Lifespan",
            preview: "Solid-state batteries are finally making their way into consumer electronics this year.",
            category: .technology,
            readTime: "5 min read",
            timeLine: 5,
            imageName: "Modern_architecture",
            isBookmarked: false,
            author: Author(
                name: "James Liu",
                avatarName: "avatar_placeholder",
                beat: "Hardware & Consumer Tech"
            ),
            body: [
                .paragraph("For years, solid-state batteries have been the promised land of consumer electronics — always five years away. That timeline is finally collapsing."),
                .paragraph("Samsung and a handful of startups have quietly begun sampling solid-state cells to device manufacturers. The cells offer roughly twice the energy density of lithium-ion, with no liquid electrolyte to degrade or catch fire."),
                .subheading("What This Means for Your Next Phone"),
                .paragraph("In practical terms, a phone that currently lasts one day could last two. A laptop that runs six hours could run twelve. The implications ripple out to electric vehicles, medical devices, and grid storage — anywhere that energy density and safety matter."),
                .pullQuote("Twice the energy density. No liquid to degrade. The implications ripple across every battery-powered device on earth."),
                .paragraph("The catch, as always, is cost. Solid-state manufacturing is still expensive at scale, which means the first devices to feature this technology will be premium flagships. Mass-market adoption is likely two to three years away.")
            ]
        ),
        
        Article(
            id: UUID(),
            source: "The Verge",
            title: "New Mars Rover Discoveries Rewrite What We Know",
            preview: "NASA's latest data suggests liquid water may have existed on Mars far more recently than previously believed.",
            category: .technology,
            readTime: "6 min read",
            timeLine: 8,
            imageName: "Mars_landscape",
            isBookmarked: false,
            author: Author(
                name: "Sarah Jenkins",
                avatarName: "avatar_placeholder",
                beat: "Space & Science"
            ),
            body: [
                .paragraph("The Perseverance rover has transmitted data that is forcing planetary scientists to rewrite their models of Martian history. Mineral deposits found in the Jezero Crater suggest liquid water was present on the surface as recently as 400,000 years ago."),
                .subheading("Why This Changes Everything"),
                .paragraph("Previous models placed Mars's wet era at roughly 3 billion years ago. Pushing that date forward by billions of years dramatically changes the calculus on whether microbial life could have survived — or might even persist in subsurface pockets today."),
                .pullQuote("400,000 years ago is, in geological terms, yesterday. Mars may not be as dead as we thought."),
                .imageWithCaption(imageName: "Mars_landscape", caption: "Jezero Crater, as imaged by the Perseverance rover's Mastcam-Z instrument."),
                .paragraph("NASA's science team is now prioritising sample sites that could preserve biosignatures from this more recent wet period. The Mars Sample Return mission, if funded, would bring those samples to Earth by the mid-2030s.")
            ]
        ),
        
        // ── BUSINESS ────────────────────────────────
        
        Article(
            id: UUID(),
            source: "BBC News",
            title: "Global Markets Reach Record Highs Amid Economic Shifts",
            preview: "Economists say this rally is driven by strong earnings reports and easing inflation concerns worldwide.",
            category: .business,
            readTime: "4 min read",
            timeLine: 4,
            imageName: "Stock_market_charts",
            isBookmarked: false,
            author: Author(
                name: "Elena Rodriguez",
                avatarName: "avatar_placeholder",
                beat: "Markets & Economy"
            ),
            body: [
                .paragraph("Global equity markets hit fresh all-time highs on Thursday, driven by a combination of stronger-than-expected corporate earnings, easing inflation data in the United States and Europe, and growing confidence that central banks are done raising interest rates."),
                .subheading("The Earnings Season Surprise"),
                .paragraph("Of the S&P 500 companies that had reported by mid-week, 78% beat analyst expectations — the highest beat rate since 2021. Technology, healthcare, and consumer discretionary led the way."),
                .pullQuote("The market is pricing in a soft landing. Whether it gets one is another question entirely."),
                .paragraph("Not everyone is celebrating. Bond markets are sending a more cautious signal, with the yield curve still inverted in several key economies. Economists warn that the full impact of 18 months of rate hikes has yet to be felt by households and small businesses.")
            ]
        ),
        
        Article(
            id: UUID(),
            source: "Forbes",
            title: "Why AI Startups Are Seeing a Surge in Seed Funding",
            preview: "Venture capital is flooding into AI infrastructure plays as big tech pulls back on internal projects.",
            category: .business,
            readTime: "6 min read",
            timeLine: 6,
            imageName: "Stock_market_charts",
            isBookmarked: false,
            author: Author(
                name: "David Park",
                avatarName: "avatar_placeholder",
                beat: "Venture Capital & Startups"
            ),
            body: [
                .paragraph("Seed-stage funding for AI startups hit a quarterly record in Q1 2024, even as overall venture investment remained subdued. The divergence tells a clear story: investors have decided AI is the one area worth betting on in a risk-off environment."),
                .subheading("Where the Money Is Flowing"),
                .paragraph("The biggest category by deal count is AI tooling — software that helps enterprises build, test, and monitor their own models. Close behind is vertical AI, where startups are building narrow but deeply specialised models for legal, medical, and financial workflows."),
                .pullQuote("In a risk-off market, AI is the one trade everyone still wants to make."),
                .paragraph("The dynamic is being accelerated by big tech's retreat. As Google, Meta, and Microsoft consolidate their AI teams and cut headcount, experienced researchers are spinning out — and bringing their networks of investors with them.")
            ]
        ),
        
        // ── POLITICS ────────────────────────────────
        
        Article(
            id: UUID(),
            source: "Reuters",
            title: "Global Regulations Proposed for Autonomous Systems",
            preview: "A new international framework aims to hold AI decision-making systems accountable under law.",
            category: .politics,
            readTime: "8 min read",
            timeLine: 3,
            imageName: "Global market",
            isBookmarked: false,
            author: Author(
                name: "Sarah Jenkins",
                avatarName: "avatar_placeholder",
                beat: "Policy & Regulation"
            ),
            body: [
                .paragraph("A coalition of 40 nations unveiled a proposed international framework this week that would require any AI system capable of making consequential decisions — in hiring, lending, criminal justice, or healthcare — to meet new standards of transparency and accountability."),
                .subheading("What the Framework Would Require"),
                .paragraph("Under the proposal, high-risk AI systems would need to be registered with a national authority, undergo third-party audits, and provide individuals with the right to request a human review of any automated decision that affects them."),
                .pullQuote("For the first time, the question is not whether to regulate AI, but how fast the rules can catch up to the technology."),
                .paragraph("The framework stops short of a binding treaty, and enforcement would be left to individual member states. Critics say this makes it largely aspirational. Supporters argue it establishes the norms that harder law can later crystallise around.")
            ]
        ),
        
        Article(
            id: UUID(),
            source: "AP News",
            title: "Senate Passes Landmark Climate Bill After Years of Debate",
            preview: "The bill includes $400 billion in clean energy investments and new emissions targets for 2035.",
            category: .politics,
            readTime: "5 min read",
            timeLine: 7,
            imageName: "Global market",
            isBookmarked: false,
            author: Author(
                name: "Michael Chen",
                avatarName: "avatar_placeholder",
                beat: "US Politics"
            ),
            body: [
                .paragraph("The US Senate passed the Clean Future Act on a party-line vote early Friday morning, capping years of negotiations with a sweeping package of clean energy tax credits, methane fees, and new EPA emissions authority."),
                .subheading("What's Actually in the Bill"),
                .paragraph("The $400 billion package includes production tax credits for wind and solar, consumer rebates for electric vehicles and heat pumps, a fee on methane emissions from oil and gas operations, and funding for environmental justice initiatives in frontline communities."),
                .pullQuote("This is the most significant climate legislation in American history. The question is whether it's enough."),
                .paragraph("The bill now goes to the House, where leaders have pledged a vote within two weeks. Environmental groups called it a historic step while simultaneously arguing that the methane provisions were weakened too much in final negotiations.")
            ]
        ),
        
        // ── HEALTH ──────────────────────────────────
        
        Article(
            id: UUID(),
            source: "Science Daily",
            title: "New Study Links Sleep Patterns to Long-Term Brain Health",
            preview: "Getting under 6 hours of sleep consistently may accelerate cognitive decline by nearly a decade.",
            category: .health,
            readTime: "4 min read",
            timeLine: 10,
            imageName: "Health Trend",
            isBookmarked: false,
            author: Author(
                name: "Dr. Priya Nair",
                avatarName: "avatar_placeholder",
                beat: "Health & Medicine"
            ),
            body: [
                .paragraph("A large-scale longitudinal study tracking 8,000 adults over 25 years has found that consistently sleeping fewer than six hours a night in midlife is associated with a 30% higher risk of developing dementia later in life."),
                .subheading("What the Research Shows"),
                .paragraph("The study, published in Nature Aging, controlled for depression, cardiovascular disease, and socioeconomic status — factors previously thought to explain the link between poor sleep and cognitive decline. The association held up even after these adjustments."),
                .pullQuote("Sleep is not a lifestyle luxury. It is a biological necessity that the brain uses to clear the waste products of daily function."),
                .imageWithCaption(imageName: "Health Trend", caption: "MRI scans show reduced grey matter density in chronically sleep-deprived subjects."),
                .paragraph("The researchers are careful to note that the study shows correlation, not causation. It's possible that early-stage neurodegeneration disrupts sleep, rather than poor sleep causing neurodegeneration. But the evidence is strong enough that the authors recommend sleep be treated as a modifiable risk factor for dementia prevention.")
            ]
        ),
        
        // ── SCIENCE ─────────────────────────────────
        
        Article(
            id: UUID(),
            source: "Science Daily",
            title: "Exploring the Deep Ocean: New Species Discovered",
            preview: "Marine biologists have catalogued over 30 previously unknown species in a single Pacific expedition.",
            category: .science,
            readTime: "7 min read",
            timeLine: 12,
            imageName: "News breakthrough",
            isBookmarked: false,
            author: Author(
                name: "Dr. Priya Nair",
                avatarName: "avatar_placeholder",
                beat: "Marine Biology & Environment"
            ),
            body: [
                .paragraph("A three-week deep-sea expedition in the eastern Pacific has returned with samples and footage of 34 species never before recorded by science. The discoveries were made at depths between 2,000 and 4,500 metres, in a region that had never been systematically surveyed."),
                .subheading("What Was Found"),
                .paragraph("Among the new species are seven previously unknown fish, twelve invertebrates including a striking transparent sea cucumber, and fifteen microbial species whose metabolic properties are already attracting interest from pharmaceutical researchers."),
                .pullQuote("We went into a part of the ocean that science had essentially ignored, and came back with 34 new species. The ocean is still full of surprises."),
                .imageWithCaption(imageName: "News breakthrough", caption: "A bioluminescent specimen collected at 3,200 metres depth during the expedition."),
                .paragraph("The expedition used a new generation of autonomous underwater vehicles capable of sustained operation at extreme depth, marking a step change in what is surveyable. Scientists estimate that less than 20% of the ocean floor has been mapped to this level of detail.")
            ]
        ),
        
        // ── TRAVEL ──────────────────────────────────
        
        Article(
            id: UUID(),
            source: "Eco Voyager",
            title: "How Urban Architecture is Evolving to Fight Climate Change",
            preview: "From vertical forests in Milan to sponge cities in China, our urban environments are changing fast.",
            category: .travel,
            readTime: "6 min read",
            timeLine: 6,
            imageName: "Modern_architecture",
            isBookmarked: false,
            author: Author(
                name: "Elena Rodriguez",
                avatarName: "avatar_placeholder",
                beat: "Architecture & Design"
            ),
            body: [
                .paragraph("Urban planning is undergoing a radical shift as environmental concerns take centre stage. Architects are now prioritising regenerative designs that not only reduce carbon footprints but actively contribute to the local ecosystem."),
                .paragraph("From vertical forests in Milan to sponge cities in China, the landscape of our urban environments is changing faster than ever before. Key to this transition is the integration of smart materials and IoT-enabled energy management systems."),
                .pullQuote("The buildings of the future won't just house people; they will breathe with them, adapting to the environment like living organisms."),
                .subheading("The Sponge City Revolution"),
                .paragraph("In many cities, the Sponge City concept is being used to manage urban runoff. By replacing concrete with permeable surfaces and creating artificial wetlands, cities can absorb rainwater, reducing the risk of flooding while simultaneously cooling the surrounding area through evaporation."),
                .imageWithCaption(imageName: "Modern_architecture", caption: "Integrated vertical greenery provides natural insulation and improves air quality."),
                .paragraph("This biophilic design strategy is proving essential as climate change intensifies weather patterns across the globe. Cities that invest in this infrastructure now are expected to face significantly lower adaptation costs in the decades ahead.")
            ]
        )
    ]
    
    // MARK: - Helpers
    
    static func articles(for category: NewsCategory) -> [Article] {
        if category == .forYou { return articles }
        return articles.filter { $0.category == category }
    }
    
    static var bookmarkedArticles: [Article] {
        return articles.filter { $0.isBookmarked }
    }
    
    // Search across title, source, preview, and category
    static func search(query: String) -> [Article] {
        let q = query.lowercased()
        let normalizedQuery = q.contains("artificial intelligence") ? "ai" : q
        return articles.filter {
            $0.title.lowercased().contains(normalizedQuery) ||
            $0.source.lowercased().contains(normalizedQuery) ||
            $0.preview.lowercased().contains(normalizedQuery) ||
            $0.category.rawValue.lowercased().contains(normalizedQuery)
        }
    }
    
    // Notifications split into today vs earlier
//    static var todayNotifications: [AppNotification] {
//        notifications.filter { $0.timeAgo.contains("h") }
//    }
//    
//    static var earlierNotifications: [AppNotification] {
//        notifications.filter { !$0.timeAgo.contains("h") }
//    }
}
