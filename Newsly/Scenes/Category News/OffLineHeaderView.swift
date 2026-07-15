//
//  OffLineHeaderView.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 31/03/2026.
//

import UIKit


class OffLineHeaderView: UIView {
    
    private let iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = UIImage(systemName: "checkmark.circle")
        imageView.tintColor = .newslyPrimary
        return imageView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Offline Access Enabled"
        label.textAlignment = .center
        label.numberOfLines = 0
        label.font = .newslyDetailsBold(size: 12)
        return label
    }()
    
    private let articlesSavedLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        label.font = .newslyDetailsBody(size: 12)
        label.textColor = .secondaryLabel
        return label
    }()
    
    private let progressBar: UIProgressView = {
        let progressView = UIProgressView(progressViewStyle: .default)
        progressView.progress = 0.0
        progressView.progressTintColor = .newslyPrimary
        progressView.trackTintColor = .systemGray5
        return progressView
    }()
    
    private let lastSyncedLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        label.font = .newslyDetailsBold(size: 11)
        label.textColor = .secondaryLabel
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        [iconImageView, titleLabel, articlesSavedLabel, progressBar, lastSyncedLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            iconImageView.topAnchor.constraint(equalTo: topAnchor),
            iconImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            iconImageView.widthAnchor.constraint(equalToConstant: 10),
            iconImageView.heightAnchor.constraint(equalToConstant: 10),
            
            titleLabel.topAnchor.constraint(equalTo: iconImageView.topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: 8),
//            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            
            articlesSavedLabel.topAnchor.constraint(equalTo: iconImageView.topAnchor),
            articlesSavedLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            
            progressBar.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            progressBar.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            progressBar.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            progressBar.heightAnchor.constraint(equalToConstant: 2),
            
            lastSyncedLabel.topAnchor.constraint(equalTo: progressBar.bottomAnchor, constant: 8),
            lastSyncedLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            lastSyncedLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -10),
            
            
        ])
    }
    
    func configure(articlesSaved: Int, lastSynced: Date){
        articlesSavedLabel.text = "\(articlesSaved) articles saved"
        progressBar.progress = 1
        lastSyncedLabel.text = "LAST SYNCED 2 MINS AGO"
    }
}
