//
//  HeaderView.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 18/03/2026.
//

import UIKit

class HeaderView: UIView {
    var onRightButtonTapped: (() -> Void)?
    var onBackButtonTapped: (() -> Void)?
    
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .newslyBold(size: 24)
        return label
    }()
    
    private let rightButton: UIButton = {
        let button = UIButton()
        button.tintColor = .black
        return button
    }()

    private let backButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        button.tintColor = .black
        button.isHidden = true
        return button
    }()
    
    private let divider: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.systemGray5
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupHeader()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupHeader()
    }
    

    private func setupHeader() {
        
        [titleLabel, rightButton, backButton, divider].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            addSubview($0)
        }

        rightButton.addTarget(self, action: #selector(rightButtonTapped), for: .touchUpInside)
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        
        
        NSLayoutConstraint.activate([
            
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            
            rightButton.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor),
            rightButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            rightButton.widthAnchor.constraint(equalToConstant: 40),
            rightButton.heightAnchor.constraint(equalToConstant: 40),

            backButton.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor),
            backButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            backButton.widthAnchor.constraint(equalToConstant: 40),
            backButton.heightAnchor.constraint(equalToConstant: 40),
            
            divider.leadingAnchor.constraint(equalTo: leadingAnchor),
            divider.trailingAnchor.constraint(equalTo: trailingAnchor),
            divider.bottomAnchor.constraint(equalTo: bottomAnchor),
            divider.heightAnchor.constraint(equalToConstant: 1)
            ])
        
    }
    
    func configure(title: String, rightButtonIcon: String) {
        titleLabel.text = title
        rightButton.setImage(UIImage(systemName: rightButtonIcon), for: .normal)
    }

    func setBackButtonHidden(_ hidden: Bool) {
        backButton.isHidden = hidden
    }

    @objc private func rightButtonTapped() {
        onRightButtonTapped?()
    }

    @objc private func backButtonTapped() {
        onBackButtonTapped?()
    }

}
