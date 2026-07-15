//
//  CategoryCardViewCell.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 14/03/2026.
//

import UIKit

class CategoryCardViewCell: UICollectionViewCell {
    
    static let identifier = "CategoryCardViewCell"
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyBold(size: 18)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .left
        label.textColor = .label
        return label
    }()
    
    private let iconImageView: UIImageView = {
        let imageView = UIImageView()
//        imageView.clipsToBounds = true
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .black
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let iconContainer: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .newslySubtle
        view.layer.cornerRadius = 16
        return view
    }()
    
    private let cardView: UIView = {
        let view = UIView()
        view.applyCardStyle()
        view.layer.borderColor = UIColor(red: 27/255.0, green: 27/255.0, blue: 29/255.0, alpha: 0.05).cgColor
        view.layer.borderWidth = 1.0
//        view.layer.shadowColor = UIColor.black.cgColor
//        view.layer.shadowOpacity = 0.08
//        view.layer.shadowRadius = 8
//        view.layer.shadowOffset = CGSize(width: 0, height: 4)
        return view
    }()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func setupUI(){
        contentView.addSubview(cardView)
        iconContainer.addSubview(iconImageView)
        cardView.addSubview(titleLabel)
        cardView.addSubview(iconContainer)
        
        contentView.layer.masksToBounds = false
        contentView.clipsToBounds = false
        
        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),

            iconContainer.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 24),
//            iconContainer.centerXAnchor.constraint(equalTo: cardView.centerXAnchor),
            iconContainer.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            iconContainer.widthAnchor.constraint(equalToConstant: 50),
            iconContainer.heightAnchor.constraint(equalToConstant: 50),

            iconImageView.centerXAnchor.constraint(equalTo: iconContainer.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: iconContainer.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 28),
            iconImageView.heightAnchor.constraint(equalToConstant: 28),

            titleLabel.topAnchor.constraint(equalTo: iconContainer.bottomAnchor, constant: 18),
//            titleLabel.centerXAnchor.constraint(equalTo: cardView.centerXAnchor),
            // ADD this
            titleLabel.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -20),
            titleLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
//            titleLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -8)
        ])
    }
    
    func configure(title: String, icon: UIImage){
        titleLabel.text = title
        iconImageView.image = icon
        
    }
}
