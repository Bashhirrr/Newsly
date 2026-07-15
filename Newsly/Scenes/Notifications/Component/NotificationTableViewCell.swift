//
//  NotificationTableViewCell.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 18/03/2026.
//

import UIKit

class NotificationTableViewCell: UITableViewCell {
    
    static let identifier = "NotificationTableViewCell"
    
    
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
    
    private let timeLineLabel: UILabel = {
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
    
    private let unReadDot: UIView = {
        let view = UIView()
        view.backgroundColor = .newslyUnreadBlue
        view.layer.cornerRadius = 4
        view.clipsToBounds = false
        view.layer.shadowColor = UIColor.systemBlue.cgColor
        view.layer.shadowOpacity = 0.6
        view.layer.shadowRadius = 4
        view.layer.shadowOffset = .zero
        return view
    }()
    
    private let thumbnailImage: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFit
        image.layer.cornerRadius = 25
        image.clipsToBounds = true
        return image
        }()
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        contentView.addSubview(sourceLabel)
        contentView.addSubview(titleLabel)
        contentView.addSubview(thumbnailImage)
        contentView.addSubview(timeLineLabel)
        contentView.addSubview(dotSeperator)
        contentView.addSubview(unReadDot)

        setupConstraints()
    }
    
    private func setupConstraints() {
        [titleLabel, sourceLabel, thumbnailImage, timeLineLabel, dotSeperator, unReadDot].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            
            thumbnailImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            thumbnailImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            thumbnailImage.widthAnchor.constraint(equalToConstant: 50),
            thumbnailImage.heightAnchor.constraint(equalToConstant: 50),
            
            titleLabel.leadingAnchor.constraint(equalTo: thumbnailImage.trailingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: unReadDot.leadingAnchor, constant: -16),
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            
            timeLineLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            timeLineLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            timeLineLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),
            
            unReadDot.topAnchor.constraint(equalTo: titleLabel.topAnchor),
            unReadDot.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            unReadDot.widthAnchor.constraint(equalToConstant: 8),
            unReadDot.heightAnchor.constraint(equalToConstant: 8),
            
            dotSeperator.leadingAnchor.constraint(equalTo: timeLineLabel.trailingAnchor, constant: 4),
            dotSeperator.centerYAnchor.constraint(equalTo: timeLineLabel.centerYAnchor),
            dotSeperator.widthAnchor.constraint(equalToConstant: 6),
            dotSeperator.heightAnchor.constraint(equalToConstant: 6),
            
            sourceLabel.leadingAnchor.constraint(equalTo: dotSeperator.trailingAnchor, constant: 4),
            sourceLabel.topAnchor.constraint(equalTo: timeLineLabel.topAnchor),
            sourceLabel.bottomAnchor.constraint(equalTo: timeLineLabel.bottomAnchor),
            
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(source: String, title: String, timeline: String, image: UIImage?, isRead: Bool){
        sourceLabel.text = source
        titleLabel.text = title
        timeLineLabel.text = timeline
        thumbnailImage.image = image
       
       unReadDot.isHidden = isRead
        contentView.backgroundColor = isRead ? .systemBackground : .newslyUnreadBackgound
    }
    
    


}
