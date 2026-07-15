//
//  NewsPreviewRowLarge.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 12/03/2026.
//

import UIKit

class NewsPreviewRowLarge: UITableViewCell {
    
    static let identifier = "NewsPreviewRowLarge"
    var onBookmarkTapped: (() -> Void)?
    var onReadMoreTapped: (() -> Void)?
    
    private let cardContainer: UIView = {
            let view = UIView()
            view.backgroundColor = .systemBackground
            view.layer.cornerRadius = 18
            view.layer.masksToBounds = true
            return view
        }()
    
    private let thumbnailImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let sourceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.preferredFont(forTextStyle: .caption1)
        label.textColor = .secondaryLabel
        return label
    }()
    
    private let bookmarkButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "bookmark"), for: .normal)
        button.tintColor = .secondaryLabel
        return button
    }()
    
    private let newsPreviewLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.preferredFont(forTextStyle: .subheadline)
        label.numberOfLines = 0
        return label
    }()
    
    private let readTimeLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.preferredFont(forTextStyle: .caption1)
        label.textColor = .secondaryLabel
        return label
    }()
    
    private let readMoreButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Read More", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .label
        button.layer.cornerRadius = 18
        button.contentEdgeInsets = UIEdgeInsets(top: 8, left: 16, bottom: 8, right: 16)
        return button
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.preferredFont(forTextStyle: .headline)
        label.numberOfLines = 0
        return label
    }()
    
    private let divider: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray5
        return view
        }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        selectionStyle = .none
                
        contentView.addSubview(cardContainer)
        
        cardContainer.addSubview(thumbnailImage)
        cardContainer.addSubview(contentStack)

        bookmarkButton.addTarget(self, action: #selector(bookmarkTapped), for: .touchUpInside)
        readMoreButton.addTarget(self, action: #selector(readMoreTapped), for: .touchUpInside)

        setupConstraints()
    }
    
    // MARK: Layout Stacks
    
    private lazy var headerStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [sourceLabel, UIView(), bookmarkButton])
        stack.axis = .horizontal
        stack.alignment = .center
        return stack
    }()
    
    private lazy var footerStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [readTimeLabel, UIView(), readMoreButton])
        stack.axis = .horizontal
        stack.alignment = .center
        return stack
    }()
    
    private lazy var contentStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            headerStack,
            titleLabel,
            newsPreviewLabel,
            divider,
            footerStack
        ])
        
        stack.axis = .vertical
        stack.spacing = 10
        stack.layoutMargins = UIEdgeInsets(top: 14, left: 16, bottom: 16, right: 16)
        stack.isLayoutMarginsRelativeArrangement = true
        
        return stack
    }()
    
    private func setupConstraints() {
        
        cardContainer.translatesAutoresizingMaskIntoConstraints = false
        thumbnailImage.translatesAutoresizingMaskIntoConstraints = false
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        divider.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            
        // Card container
        
        cardContainer.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
        cardContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
        cardContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
        cardContainer.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),
        
        // Image
        
        thumbnailImage.topAnchor.constraint(equalTo: cardContainer.topAnchor),
        thumbnailImage.leadingAnchor.constraint(equalTo: cardContainer.leadingAnchor),
        thumbnailImage.trailingAnchor.constraint(equalTo: cardContainer.trailingAnchor),
        thumbnailImage.heightAnchor.constraint(equalToConstant: 200),
        
        // Content
        
        contentStack.topAnchor.constraint(equalTo: thumbnailImage.bottomAnchor),
        contentStack.leadingAnchor.constraint(equalTo: cardContainer.leadingAnchor),
        contentStack.trailingAnchor.constraint(equalTo: cardContainer.trailingAnchor),
        contentStack.bottomAnchor.constraint(equalTo: cardContainer.bottomAnchor),
        
        // Divider
        
        divider.heightAnchor.constraint(equalToConstant: 1)
        ])
        
    }
        
     
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(article: Article, isBookmarked: Bool) {
        thumbnailImage.image = UIImage(named: article.imageName)
        sourceLabel.text = article.category.rawValue.uppercased()
        sourceLabel.font = .newslyDetailsBold(size: 12)
        sourceLabel.textColor = .secondaryLabel
        titleLabel.text = article.title
        titleLabel.font = .newslyBold(size: 20)
        newsPreviewLabel.text = article.preview
        newsPreviewLabel.font = .newslyBody(size: 16)
        newsPreviewLabel.textColor = .secondaryLabel
        readTimeLabel.text = article.readTime
        bookmarkButton.setImage(UIImage(systemName: isBookmarked ? "bookmark.fill" : "bookmark"), for: .normal)
    }

    @objc private func bookmarkTapped() {
        onBookmarkTapped?()
    }

    @objc private func readMoreTapped() {
        onReadMoreTapped?()
    }
}
