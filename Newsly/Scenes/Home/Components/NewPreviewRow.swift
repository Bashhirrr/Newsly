//
//  NewPreviewRow.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 12/03/2026.
//

import Foundation
import UIKit

class NewPreviewRow: UITableViewCell {
    
    static let identifier = "NewPreviewRow"
    
    
    private let sourceLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyBold(size: 11)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyBold(size: 18)
        label.numberOfLines = 3
        label.lineBreakMode = .byTruncatingTail
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let timeLineLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyBody(size: 11)
        label.textColor = .newslyPrimary
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let bookmarkButton: UIButton = {
       let button = UIButton(type: .system)
       button.setImage(UIImage(systemName: "bookmark"), for: .normal)
       button.tintColor = .gray
       button.translatesAutoresizingMaskIntoConstraints = false
       return button
       }()
    
    private let divider: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.systemGray5
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
        }()
    
    private let thumbnailImage: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        image.layer.cornerRadius = 12
        image.clipsToBounds = true
        image.translatesAutoresizingMaskIntoConstraints = false
        return image
        }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        contentView.addSubview(sourceLabel)
        contentView.addSubview(titleLabel)
        contentView.addSubview(bookmarkButton)
        contentView.addSubview(thumbnailImage)
        contentView.addSubview(timeLineLabel)
        contentView.addSubview(divider)


        setupConstraints()
    }
    
    private func setupConstraints() {
        
        bookmarkButton.addTarget(self, action: #selector(bookmarkTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([

            thumbnailImage.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            thumbnailImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            thumbnailImage.widthAnchor.constraint(equalToConstant: 90),
            thumbnailImage.heightAnchor.constraint(equalToConstant: 90),

            sourceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
//            sourceLabel.trailingAnchor.constraint(equalTo: thumbnailImage.leadingAnchor, constant: -12),
            sourceLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            
            timeLineLabel.leadingAnchor.constraint(equalTo: sourceLabel.trailingAnchor, constant: 6),
            timeLineLabel.trailingAnchor.constraint(lessThanOrEqualTo: thumbnailImage.leadingAnchor, constant: -12),
            timeLineLabel.centerYAnchor.constraint(equalTo: sourceLabel.centerYAnchor),

            titleLabel.leadingAnchor.constraint(equalTo: sourceLabel.leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: thumbnailImage.leadingAnchor, constant: -12),
            titleLabel.topAnchor.constraint(equalTo: sourceLabel.bottomAnchor, constant: 8),

            bookmarkButton.leadingAnchor.constraint(equalTo: sourceLabel.leadingAnchor),
            bookmarkButton.bottomAnchor.constraint(equalTo: divider.topAnchor, constant: -15),
            bookmarkButton.widthAnchor.constraint(equalToConstant: 24),
            bookmarkButton.heightAnchor.constraint(equalToConstant: 24),

            divider.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            divider.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            divider.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            divider.heightAnchor.constraint(equalToConstant: 1)
        ])
    }
    
    func configure(source: String, title: String, image: UIImage?, timeLine: String?) {
        sourceLabel.text = source
        titleLabel.text = title
        thumbnailImage.image = image
        timeLineLabel.text = timeLine
    }
    
    func setBookmarked(_ isBookmarked: Bool) {
            let imageName = isBookmarked ? "bookmark.fill" : "bookmark"
            bookmarkButton.setImage(UIImage(systemName: imageName), for: .normal)
        }
    
    // In NewPreviewRow
    var onBookmarkTapped: (() -> Void)?

    @objc private func bookmarkTapped() {
        onBookmarkTapped?()
    }
    // wire it: bookmarkButton.addTarget(self, action: #selector(bookmarkTapped), for: .touchUpInside)
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
