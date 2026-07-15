//
//  NotificationSectionHeader.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 24/03/2026.
//

import UIKit

class NotificationSectionHeader: UITableViewHeaderFooterView {
    
    static let identifier = "NotificationSectionHeader"
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyBold(size: 24)
        label.textColor = .newslyPrimary
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(reuseIdentifier: String?) {
        super.init(reuseIdentifier: reuseIdentifier)
        contentView.addSubview(titleLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            titleLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }
    
    func configure(title: String) {
        titleLabel.text = title
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
