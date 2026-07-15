//
//  OfflineStateViewController.swift
//  Newsly
//

import UIKit

final class OfflineStateViewController: UIViewController {
    private let headerView = HeaderView()
    private let tableView = UITableView()
    private var cachedArticles: [Article] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .newslySubtle
        cachedArticles = BookmarkManager.shared.fetchAll()
        if cachedArticles.isEmpty {
            cachedArticles = Array(MockData.articles.prefix(3))
        }
        setupHeader()
        setupHero()
        setupTableView()
    }

    private let heroView = UIView()

    private func setupHeader() {
        headerView.translatesAutoresizingMaskIntoConstraints = false
        headerView.configure(title: "Newsly", rightButtonIcon: "arrow.clockwise")
        headerView.setBackButtonHidden(false)
        headerView.onBackButtonTapped = { [weak self] in self?.navigationController?.popViewController(animated: true) }
        headerView.onRightButtonTapped = { [weak self] in
            self?.showAlert(title: "Connection checked", message: "This demo is running with mocked offline data.")
        }
        view.addSubview(headerView)
        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 56)
        ])
    }

    private func setupHero() {
        heroView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(heroView)

        let icon = UIImageView(image: UIImage(systemName: "wifi.slash"))
        icon.tintColor = .systemGray2
        icon.backgroundColor = .systemGray6
        icon.contentMode = .scaleAspectFit
        icon.layer.cornerRadius = 40

        let title = UILabel()
        title.text = "You're offline"
        title.font = .newslyBold(size: 24)
        title.textAlignment = .center

        let subtitle = UILabel()
        subtitle.text = "Connect to the internet to see the latest news. Cached articles are available below."
        subtitle.font = .newslyBody(size: 16)
        subtitle.textColor = .secondaryLabel
        subtitle.textAlignment = .center
        subtitle.numberOfLines = 0

        let stack = UIStackView(arrangedSubviews: [icon, title, subtitle])
        stack.axis = .vertical
        stack.spacing = 18
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        heroView.addSubview(stack)

        NSLayoutConstraint.activate([
            heroView.topAnchor.constraint(equalTo: headerView.bottomAnchor),
            heroView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 18),
            heroView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -18),
            heroView.heightAnchor.constraint(equalToConstant: 250),
            stack.centerYAnchor.constraint(equalTo: heroView.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: heroView.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: heroView.trailingAnchor, constant: -20),
            icon.widthAnchor.constraint(equalToConstant: 80),
            icon.heightAnchor.constraint(equalToConstant: 80)
        ])
    }

    private func setupTableView() {
        tableView.register(NewsPreviewRowLarge.self, forCellReuseIdentifier: NewsPreviewRowLarge.identifier)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: heroView.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension OfflineStateViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        cachedArticles.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let article = cachedArticles[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: NewsPreviewRowLarge.identifier, for: indexPath) as! NewsPreviewRowLarge
        cell.configure(article: article, isBookmarked: true)
        cell.onReadMoreTapped = { [weak self] in self?.open(article) }
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        430
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        open(cachedArticles[indexPath.row])
    }

    private func open(_ article: Article) {
        let vc = NewsDetailsViewController()
        vc.article = article
        vc.hidesBottomBarWhenPushed = true
        navigationController?.pushViewController(vc, animated: true)
    }
}
