//
//  SettingsViewController.swift
//  Newsly
//

import UIKit

final class SettingsViewController: UIViewController {
    private let headerView = HeaderView()
    private let scrollView = UIScrollView()
    private let stackView = UIStackView()
    private let darkModeSwitch = UISwitch()
    private let textSizeValueLabel = UILabel()
    private let cacheValueLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .newslySubtle
        setupHeader()
        setupScrollView()
        buildContent()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        darkModeSwitch.isOn = LocalSettingsStore.shared.isDarkModeEnabled
        textSizeValueLabel.text = LocalSettingsStore.shared.preferredTextSize
    }

    private func setupHeader() {
        headerView.translatesAutoresizingMaskIntoConstraints = false
        headerView.configure(title: "Settings", rightButtonIcon: "rectangle.portrait.and.arrow.right")
        headerView.onRightButtonTapped = { [weak self] in self?.showSignedOutAlert() }
        view.addSubview(headerView)

        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 56)
        ])
    }

    private func setupScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 24

        view.addSubview(scrollView)
        scrollView.addSubview(stackView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: headerView.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            stackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 26),
            stackView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -26),
            stackView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -32)
        ])
    }

    private func buildContent() {
        stackView.addArrangedSubview(premiumView())
        stackView.addArrangedSubview(section(title: "APPEARANCE", rows: [
            settingsRow(icon: "moon.circle.fill", iconColor: .newslyPrimary, title: "Dark Mode", accessory: darkModeSwitch),
            settingsRow(icon: "textformat.size", iconColor: .systemBlue, title: "Text Size", accessory: valueAccessory(label: textSizeValueLabel), action: #selector(changeTextSize))
        ]))
        stackView.addArrangedSubview(section(title: "STORAGE & PERFORMANCE", rows: [
            settingsRow(icon: "wifi.slash", iconColor: .systemTeal, title: "Offline Library", accessory: chevron(), action: #selector(showOfflineLibrary)),
            settingsRow(icon: "externaldrive.fill.badge.minus", iconColor: .systemOrange, title: "Clear Cache", accessory: valueAccessory(label: cacheValueLabel), action: #selector(clearCache))
        ]))
        stackView.addArrangedSubview(section(title: "ABOUT", rows: [
            settingsRow(icon: "info.circle.fill", iconColor: .newslyPrimary, title: "About Newsly", accessory: chevron(), action: #selector(showAbout)),
            settingsRow(icon: "lock.fill", iconColor: .systemGreen, title: "Privacy Policy", accessory: chevron(), action: #selector(showPrivacy))
        ]))

        let footer = UILabel()
        footer.text = "Newsly v4.2.0 (Build 892)\nMade with care for readers"
        footer.font = .newslyBody(size: 12)
        footer.textColor = .secondaryLabel
        footer.textAlignment = .center
        footer.numberOfLines = 0
        stackView.addArrangedSubview(footer)

        darkModeSwitch.addTarget(self, action: #selector(darkModeChanged), for: .valueChanged)
        cacheValueLabel.text = "124 MB"
        textSizeValueLabel.text = LocalSettingsStore.shared.preferredTextSize
    }

    private func premiumView() -> UIView {
        let container = UIView()
        let icon = UIImageView(image: UIImage(systemName: "newspaper.fill"))
        icon.tintColor = .white
        icon.backgroundColor = .newslyPrimary
        icon.contentMode = .scaleAspectFit
        icon.layer.cornerRadius = 18

        let title = UILabel()
        title.text = "Newsly Premium"
        title.font = .newslyBold(size: 22)
        title.textAlignment = .center

        let subtitle = UILabel()
        subtitle.text = MockData.currentUser.isPremium ? "Monthly Subscription Active" : "Demo Subscription"
        subtitle.font = .newslyBody(size: 15)
        subtitle.textColor = .secondaryLabel
        subtitle.textAlignment = .center

        [icon, title, subtitle].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            container.addSubview($0)
        }

        NSLayoutConstraint.activate([
            icon.topAnchor.constraint(equalTo: container.topAnchor),
            icon.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            icon.widthAnchor.constraint(equalToConstant: 80),
            icon.heightAnchor.constraint(equalToConstant: 80),
            title.topAnchor.constraint(equalTo: icon.bottomAnchor, constant: 14),
            title.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            title.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            subtitle.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 4),
            subtitle.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            subtitle.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            subtitle.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])

        return container
    }

    private func section(title: String, rows: [UIView]) -> UIView {
        let label = UILabel()
        label.text = title
        label.font = .newslyDetailsBold(size: 13)
        label.textColor = .secondaryLabel

        let card = UIStackView(arrangedSubviews: rows)
        card.axis = .vertical
        card.backgroundColor = .systemBackground
        card.layer.cornerRadius = 18
        card.clipsToBounds = true

        let stack = UIStackView(arrangedSubviews: [label, card])
        stack.axis = .vertical
        stack.spacing = 10
        return stack
    }

    private func settingsRow(icon: String, iconColor: UIColor, title: String, accessory: UIView, action: Selector? = nil) -> UIView {
        let row = UIControl()
        row.backgroundColor = .systemBackground
        if let action = action {
            row.addTarget(self, action: action, for: .touchUpInside)
        }

        let iconView = UIImageView(image: UIImage(systemName: icon))
        iconView.tintColor = .white
        iconView.backgroundColor = iconColor
        iconView.contentMode = .scaleAspectFit
        iconView.layer.cornerRadius = 15

        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .newslyBody(size: 17)

        [iconView, titleLabel, accessory].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            row.addSubview($0)
        }

        NSLayoutConstraint.activate([
            row.heightAnchor.constraint(equalToConstant: 58),
            iconView.leadingAnchor.constraint(equalTo: row.leadingAnchor, constant: 16),
            iconView.centerYAnchor.constraint(equalTo: row.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 30),
            iconView.heightAnchor.constraint(equalToConstant: 30),
            titleLabel.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: 14),
            titleLabel.centerYAnchor.constraint(equalTo: row.centerYAnchor),
            accessory.trailingAnchor.constraint(equalTo: row.trailingAnchor, constant: -16),
            accessory.centerYAnchor.constraint(equalTo: row.centerYAnchor),
            titleLabel.trailingAnchor.constraint(lessThanOrEqualTo: accessory.leadingAnchor, constant: -12)
        ])

        return row
    }

    private func valueAccessory(label: UILabel) -> UIView {
        label.font = .newslyBody(size: 15)
        label.textColor = .secondaryLabel
        return label
    }

    private func chevron() -> UIImageView {
        let imageView = UIImageView(image: UIImage(systemName: "chevron.right"))
        imageView.tintColor = .secondaryLabel
        return imageView
    }

    @objc private func darkModeChanged() {
        LocalSettingsStore.shared.isDarkModeEnabled = darkModeSwitch.isOn
    }

    @objc private func changeTextSize() {
        let alert = UIAlertController(title: "Text Size", message: nil, preferredStyle: .actionSheet)
        ["Small", "Medium", "Large"].forEach { size in
            alert.addAction(UIAlertAction(title: size, style: .default) { _ in
                LocalSettingsStore.shared.preferredTextSize = size
                self.textSizeValueLabel.text = size
            })
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }

    @objc private func clearCache() {
        BookmarkManager.shared.clear()
        cacheValueLabel.text = "0 MB"
        showAlert(title: "Cache cleared", message: "Saved demo articles and cached data were cleared.")
    }

    @objc private func showOfflineLibrary() {
        let vc = OfflineStateViewController()
        vc.hidesBottomBarWhenPushed = true
        navigationController?.pushViewController(vc, animated: true)
    }

    @objc private func showAbout() {
        showAlert(title: "About Newsly", message: "Newsly is running in mock-data mode with local bookmarks, settings, and demo articles.")
    }

    @objc private func showPrivacy() {
        showAlert(title: "Privacy Policy", message: "This demo keeps data on this device. No backend or analytics service is connected.")
    }

    private func showSignedOutAlert() {
        let alert = UIAlertController(title: "Sign out?", message: "This returns to the mocked sign-in screen.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Sign Out", style: .destructive) { _ in
            self.view.window?.rootViewController = UINavigationController(rootViewController: AuthViewController())
            self.view.window?.makeKeyAndVisible()
        })
        present(alert, animated: true)
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
