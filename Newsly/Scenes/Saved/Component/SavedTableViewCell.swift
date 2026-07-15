//
//  SavedTableViewCell.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 26/03/2026.
//

import UIKit

class SavedTableViewCell: UITableViewCell {
    
    static let identifier = "SavedTableViewCell"
    
    private let thumbnailImage: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFit
        image.layer.cornerRadius = 15
        image.clipsToBounds = true
        return image
        }()
    
    private let sourceLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyBold(size: 11)
        return label
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyBold(size: 18)
        label.numberOfLines = 3
        label.lineBreakMode = .byTruncatingTail
        return label
    }()
    
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyBody(size: 11)
        label.textColor = .newslyPrimary
        return label
    }()
    
    private let dotSeperator: UIView = {
        let view = UIView()
        view.backgroundColor = .newslySubtle
        view.layer.cornerRadius = 3
        view.clipsToBounds = true
        return view
    }()
    
    private let bookmarkButton: UIButton = {
       let button = UIButton(type: .system)
       button.setImage(UIImage(systemName: "bookmark.fill"), for: .normal)
       button.tintColor = .gray
       return button
       }()
    
    
    private let divider: UIView = {
        let view = UIView()
        view.backgroundColor = .newslySubtle
        view.layer.cornerRadius = 3
        view.clipsToBounds = true
        return view
    }()
    

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        contentView.addSubview(sourceLabel)
        contentView.addSubview(titleLabel)
        contentView.addSubview(thumbnailImage)
        contentView.addSubview(dateLabel)
        contentView.addSubview(dotSeperator)
        contentView.addSubview(bookmarkButton)
        contentView.addSubview(divider)

        setupConstraints()
    }
    
    
    private func setupConstraints() {
        [titleLabel, sourceLabel, thumbnailImage, dateLabel, dotSeperator, bookmarkButton, divider].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        bookmarkButton.addTarget(self, action: #selector(bookmarkTapped), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            // Thumbnail
            thumbnailImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            thumbnailImage.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            thumbnailImage.widthAnchor.constraint(equalToConstant: 50),
            thumbnailImage.heightAnchor.constraint(equalToConstant: 50),

            // Title label
            titleLabel.leadingAnchor.constraint(equalTo: thumbnailImage.trailingAnchor, constant: 16),
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: bookmarkButton.leadingAnchor, constant: -8),

            // Source label
            sourceLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            sourceLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            sourceLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),

            // Dot separator
            dotSeperator.leadingAnchor.constraint(equalTo: sourceLabel.trailingAnchor, constant: 4),
            dotSeperator.centerYAnchor.constraint(equalTo: sourceLabel.centerYAnchor),
            dotSeperator.widthAnchor.constraint(equalToConstant: 6),
            dotSeperator.heightAnchor.constraint(equalToConstant: 6),

            // Date label
            dateLabel.leadingAnchor.constraint(equalTo: dotSeperator.trailingAnchor, constant: 4),
            dateLabel.centerYAnchor.constraint(equalTo: sourceLabel.centerYAnchor),
            dateLabel.trailingAnchor.constraint(lessThanOrEqualTo: bookmarkButton.leadingAnchor, constant: -8),

            // Bookmark button
            
            
            bookmarkButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            bookmarkButton.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            bookmarkButton.widthAnchor.constraint(equalToConstant: 24),
            bookmarkButton.heightAnchor.constraint(equalToConstant: 24),

            // Divider
            divider.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            divider.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            divider.topAnchor.constraint(equalTo: sourceLabel.bottomAnchor, constant: 8),
            divider.heightAnchor.constraint(equalToConstant: 1)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(source: String, title: String, image: UIImage?, date: String){
        sourceLabel.text = source
        titleLabel.text = title
        dateLabel.text = date
        thumbnailImage.image = image
       
    }
    
    // In SavedTableViewCell
    var onBookmarkTapped: (() -> Void)?

    @objc private func bookmarkTapped() {
        onBookmarkTapped?()
    }
    
}
