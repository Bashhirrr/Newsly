//
//  NewsDetailsViewController.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 24/03/2026.
//

import UIKit

class NewsDetailsViewController: UIViewController {
    
    var article: Article?
    
    var onBookmarkTapped: (() -> Void)?
    
//    let bookmarkButton = UIBarButtonItem(image: UIImage(systemName: "bookmark"), style: .plain, target: self, action: #selector(bookmarkButtonTapped))
//    let shareButton = UIBarButtonItem(image: UIImage(systemName: "square.and.arrow.up"), style: .plain, target: self, action: #selector(shareButtonTapped))
    
    private let scrollView = UIScrollView()
        
    private let stackView = UIStackView()
    
    private let contentView = UIView()
    
    private let heroImageView: UIImageView = {
        
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyBold(size: 32)
        label.numberOfLines = 0
        return label
    }()
    
    private let topDivider: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.systemGray5
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
        }()
    
    private let sourceImage: UIImageView = {
        
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 25
        return imageView
    }()

    private let sourceLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyDetailsBold(size: 14)
        label.textColor = .newslyGray
        return label
    }()
    
    private let categoryLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyDetailsBody(size: 12)
        label.textColor = .newslyGray
        label.numberOfLines = 0
        return label
    }()
    
    private let dotSeperator: UIView = {
        let view = UIView()
        view.backgroundColor = .newslySubtle
        view.layer.cornerRadius = 3
        view.clipsToBounds = true
        return view
    }()
    
    private let readTimeLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyDetailsBody(size: 12)
        label.textColor = .newslyGray
        return label
    }()

    private let timeLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyDetailsBold(size: 12)
        label.textColor = .newslyGray
        return label
    }()
    
    private let bottomDivider: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.systemGray5
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
        }()
    
    private lazy var horizontalStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            categoryLabel,
            dotSeperator,
            readTimeLabel
        ])
        
        stack.axis = .horizontal
        stack.spacing = 10
        stack.alignment = .center
        
        return stack
        
    }()
    
    private lazy var verticalStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            sourceLabel,
            horizontalStack
        ])
        
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .leading
        
        return stack
    }()
    
    private lazy var rowStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            sourceImage,
            verticalStack,
            UIView(),
            timeLabel
        ])
        
        stack.axis = .horizontal
        stack.spacing = 10
        stack.alignment = .center
        
        return stack
    }()
    
    private lazy var mainStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            topDivider,
            rowStack,
            bottomDivider
        ])
        
        stack.axis = .vertical
        stack.spacing = 15
//        stack.layoutMargins = UIEdgeInsets(top: 14, left: 16, bottom: 16, right: 16)
//        stack.isLayoutMarginsRelativeArrangement = true
//        
        return stack
    }()
 

    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationBar()
        setupScrollView()
        setupHeroImageView()
        setupStackView()
        setupSourceRow()
        setupArticleHeader()
        buildArticleBody()
        


        // Do any additional setup after loading the view.
    }
    
    private func setupNavigationBar() {
//        let appearance = UINavigationBarAppearance()
//        appearance.configureWithTransparentBackground()
//        navigationController?.navigationBar.standardAppearance = appearance
//        navigationController?.navigationBar.scrollEdgeAppearance = appearance
//        navigationController?.navigationBar.compactAppearance = appearance
//        navigationController?.navigationBar.compactScrollEdgeAppearance = appearance

        guard let article = article else { return }
        let isBookmarked = BookmarkManager.shared.isBookmarked(article)
        let bookmarkIcon = isBookmarked ? "bookmark.fill" : "bookmark"
        let bookmarkButton = UIBarButtonItem(image: UIImage(systemName: bookmarkIcon), style: .plain, target: self, action: #selector(bookmarkButtonTapped))
        let shareButton = UIBarButtonItem(image: UIImage(systemName: "square.and.arrow.up"), style: .plain, target: self, action: #selector(shareButtonTapped))
        
        navigationItem.rightBarButtonItems = [shareButton, bookmarkButton]
    }
    
    
    private func setupScrollView() {
        view.addSubview(scrollView)
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        scrollView.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
    }
    
    private func setupStackView() {
        
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.alignment = .fill
        stackView.distribution = .fill
        
        contentView.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
                
        NSLayoutConstraint.activate([
            
            stackView.topAnchor.constraint(equalTo: heroImageView.bottomAnchor, constant: 16),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
        
    private func setupHeroImageView() {
        
        contentView.addSubview(heroImageView)
        heroImageView.translatesAutoresizingMaskIntoConstraints = false
        heroImageView.image = UIImage(named: article?.imageName ?? "")
        
        NSLayoutConstraint.activate([
            heroImageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            heroImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            heroImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            heroImageView.heightAnchor.constraint(equalToConstant: 250)
        ])
        
        
    }
    
    private func setupSourceRow() {
        
        sourceImage.widthAnchor.constraint(equalToConstant: 50).isActive = true
        sourceImage.heightAnchor.constraint(equalToConstant: 50).isActive = true
        
        dotSeperator.widthAnchor.constraint(equalToConstant: 6).isActive = true
        dotSeperator.heightAnchor.constraint(equalToConstant: 6).isActive = true
        
        topDivider.heightAnchor.constraint(equalToConstant: 1).isActive = true
        bottomDivider.heightAnchor.constraint(equalToConstant: 1).isActive = true
    }
    
    private func setupArticleHeader() {
        guard let article = article else { return }
        
        titleLabel.text = article.title
        sourceLabel.text = article.source
        categoryLabel.text = "\(article.category.rawValue)"
        readTimeLabel.text = article.readTime
        timeLabel.text = article.timeAgoText
        sourceImage.image = UIImage(named: article.imageName)
        sourceImage.layer.cornerRadius = 25
        
        // 👇 order matters — this is the visual order top to bottom
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(mainStack)
    }
    
    private func buildArticleBody() {
        guard let article = article else { return }
        
        for block in article.body {
            
            let view: UIView
            
            switch block {
                
            case .paragraph(let text):
                view = makeParagraphView(text: text)
                
            case .pullQuote(let text):
                view = makePullQuoteView(text: text)
                
            case .subheading(let text):
                view = makeSubheadingView(text: text)
                
            case .imageWithCaption(let imageName, let caption):
                view = makeImageView(imageName: imageName, caption: caption)
                 
            }
            stackView.addArrangedSubview(view)
        }
    }
    
    // Each function creates and returns a ready-to-use view
    private func makeParagraphView(text: String) -> UIView {
        let label = UILabel()
        label.text = text
        label.textColor = .newslyGray
        label.font = .newslyDetailsBody(size: 18)
        label.numberOfLines = 0
        
        return label
    }
    private func makePullQuoteView(text: String) -> UIView {
        let containerView = UIView()
//        containerView.layoutMargins = UIEdgeInsets(top: 12, left: 0, bottom: 12, right: 0)
//                containerView.isLayoutMarginsRelativeArrangement = true
        
        let barView = UIView()
        barView.backgroundColor = .newslyPrimary
        
        let label = UILabel()
        label.text = "“\(text)”"
        label.textAlignment = .center
        
        label.font = .newslyBold(size: 24)
        label.numberOfLines = 0
        
        containerView.addSubview(barView)
        containerView.addSubview(label)
        
        [label, barView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
                // Bar
                barView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
                barView.topAnchor.constraint(equalTo: containerView.topAnchor),
                barView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
                barView.widthAnchor.constraint(equalToConstant: 4),
                
                // Label
                label.leadingAnchor.constraint(equalTo: barView.trailingAnchor, constant: 12),
                label.topAnchor.constraint(equalTo: containerView.topAnchor),
                label.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
                label.bottomAnchor.constraint(equalTo: containerView.bottomAnchor)
            ])
        
        return containerView
    }
    private func makeSubheadingView(text: String) -> UIView {
        let label = UILabel()
        label.text = text
        label.font = .newslyBold(size: 18)
        label.numberOfLines = 0

        return label
    }
    private func makeImageView(imageName: String, caption: String) -> UIView {
        let containerView = UIView()
        containerView.layoutMargins = UIEdgeInsets(top: 12, left: 0, bottom: 12, right: 0)
        
        let label = UILabel()
        label.text = caption
        label.font = .newslyBody(size: 14)
        label.numberOfLines = 0
        
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        image.layer.cornerRadius = 12
        image.clipsToBounds = true
        image.image = UIImage(named: imageName)
        
        [label, containerView, image].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        containerView.addSubview(label)
        containerView.addSubview(image)
        
        NSLayoutConstraint.activate([
            image.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            image.topAnchor.constraint(equalTo: containerView.topAnchor),
            image.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            image.heightAnchor.constraint(equalToConstant: 200),
            
            label.topAnchor.constraint(equalTo: image.bottomAnchor, constant: 8),
            label.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            label.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            label.bottomAnchor.constraint(equalTo: containerView.bottomAnchor)
        ])
        
        return containerView
    }
    
    
    
    @objc private func bookmarkButtonTapped() {
        guard let article = article else { return }
        if BookmarkManager.shared.isBookmarked(article) {
            BookmarkManager.shared.remove(article)
            navigationItem.rightBarButtonItems?[1].image = UIImage(systemName: "bookmark")
        } else {
            BookmarkManager.shared.save(article)
            navigationItem.rightBarButtonItems?[1].image = UIImage(systemName: "bookmark.fill")
        }
    }
    
    @objc private func shareButtonTapped() {
        guard let article = article else { return }
        let shareText = "\(article.title)\n\n\(article.preview)"
        let controller = UIActivityViewController(activityItems: [shareText], applicationActivities: nil)
        present(controller, animated: true)
    }



}
