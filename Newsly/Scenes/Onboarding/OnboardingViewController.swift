//
//  OnboardingViewController.swift
//  Newsly
//

import UIKit

final class OnboardingViewController: UIViewController {
    private let pages = [
        ("newspaper", "Your world,\ncurated.", "The most important stories from sources you trust, all in one place."),
        ("bookmark", "Save stories\nfor later.", "Bookmark articles and keep a small offline reading list ready whenever you need it."),
        ("slider.horizontal.3", "Tune your\nperspective.", "Follow categories, search topics, and shape a feed that feels useful.")
    ]

    private var currentPage = 0
    private let skipButton = UIButton(type: .system)
    private let iconView = UIImageView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let pageControl = UIPageControl()
    private let continueButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupViews()
        renderPage()
    }

    private func setupViews() {
        skipButton.setTitle("Skip", for: .normal)
        skipButton.setTitleColor(.secondaryLabel, for: .normal)
        skipButton.titleLabel?.font = .newslyBody(size: 16)
        skipButton.addTarget(self, action: #selector(finish), for: .touchUpInside)

        let iconContainer = UIView()
        iconContainer.backgroundColor = .newslySubtle
        iconContainer.layer.cornerRadius = 28
        iconContainer.layer.shadowColor = UIColor.black.cgColor
        iconContainer.layer.shadowOpacity = 0.08
        iconContainer.layer.shadowRadius = 20
        iconContainer.layer.shadowOffset = CGSize(width: 0, height: 12)

        iconView.contentMode = .scaleAspectFit
        iconView.tintColor = .newslyPrimary

        titleLabel.font = .newslyBold(size: 38)
        titleLabel.numberOfLines = 0
        titleLabel.textAlignment = .center

        subtitleLabel.font = .newslyBody(size: 17)
        subtitleLabel.textColor = .secondaryLabel
        subtitleLabel.numberOfLines = 0
        subtitleLabel.textAlignment = .center

        pageControl.numberOfPages = pages.count
        pageControl.currentPageIndicatorTintColor = .newslyPrimary
        pageControl.pageIndicatorTintColor = .systemGray4

        continueButton.setTitle("Continue", for: .normal)
        continueButton.setTitleColor(.white, for: .normal)
        continueButton.titleLabel?.font = .newslyBold(size: 18)
        continueButton.backgroundColor = .newslyPrimary
        continueButton.layer.cornerRadius = 28
        continueButton.addTarget(self, action: #selector(continueTapped), for: .touchUpInside)

        [skipButton, iconContainer, titleLabel, subtitleLabel, pageControl, continueButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        iconContainer.addSubview(iconView)
        iconView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            skipButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 18),
            skipButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            iconContainer.topAnchor.constraint(equalTo: skipButton.bottomAnchor, constant: 72),
            iconContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            iconContainer.widthAnchor.constraint(equalToConstant: 220),
            iconContainer.heightAnchor.constraint(equalToConstant: 220),

            iconView.centerXAnchor.constraint(equalTo: iconContainer.centerXAnchor),
            iconView.centerYAnchor.constraint(equalTo: iconContainer.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 96),
            iconView.heightAnchor.constraint(equalToConstant: 96),

            titleLabel.topAnchor.constraint(equalTo: iconContainer.bottomAnchor, constant: 42),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),

            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 18),
            subtitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 34),
            subtitleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -34),

            continueButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            continueButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            continueButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -28),
            continueButton.heightAnchor.constraint(equalToConstant: 58),

            pageControl.bottomAnchor.constraint(equalTo: continueButton.topAnchor, constant: -28),
            pageControl.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    private func renderPage() {
        let page = pages[currentPage]
        iconView.image = UIImage(systemName: page.0)
        titleLabel.text = page.1
        subtitleLabel.text = page.2
        pageControl.currentPage = currentPage
        continueButton.setTitle(currentPage == pages.count - 1 ? "Get Started" : "Continue", for: .normal)
    }

    @objc private func continueTapped() {
        if currentPage < pages.count - 1 {
            currentPage += 1
            UIView.transition(with: view, duration: 0.25, options: .transitionCrossDissolve) {
                self.renderPage()
            }
        } else {
            finish()
        }
    }

    @objc private func finish() {
        LocalSettingsStore.shared.hasCompletedOnboarding = true
        view.window?.rootViewController = UINavigationController(rootViewController: AuthViewController())
        view.window?.makeKeyAndVisible()
    }
}
