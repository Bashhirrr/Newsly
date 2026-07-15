//
//  SearchViewController.swift
//  Newsly
//

import UIKit

final class SearchViewController: UIViewController {
    private let headerView = HeaderView()
    private let searchBar = UISearchBar()
    private let tableView = UITableView()
    private let emptyView = UIView()
    private let topicsStack = UIStackView()

    private var allArticles: [Article] = MockData.articles
    private var results: [Article] = MockData.search(query: "Artificial Intelligence")

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupHeader()
        setupSearchBar()
        setupTableView()
        setupEmptyView()
        updateState()
    }

    private func setupHeader() {
        headerView.translatesAutoresizingMaskIntoConstraints = false
        headerView.configure(title: "Search News", rightButtonIcon: "xmark")
        headerView.setBackButtonHidden(false)
        headerView.onBackButtonTapped = { [weak self] in self?.navigationController?.popViewController(animated: true) }
        headerView.onRightButtonTapped = { [weak self] in self?.navigationController?.popViewController(animated: true) }
        view.addSubview(headerView)

        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 56)
        ])
    }

    private func setupSearchBar() {
        searchBar.placeholder = "Search topics, sources, stories"
        searchBar.searchBarStyle = .minimal
        searchBar.text = "Artificial Intelligence"
        searchBar.delegate = self
        searchBar.translatesAutoresizingMaskIntoConstraints = false

        if let textField = searchBar.value(forKey: "searchField") as? UITextField {
            textField.backgroundColor = .newslySubtle
            textField.font = .newslyBody(size: 16)
            textField.layer.cornerRadius = 22
            textField.clipsToBounds = true
        }

        view.addSubview(searchBar)
        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: 18),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            searchBar.heightAnchor.constraint(equalToConstant: 56)
        ])
    }

    private func setupTableView() {
        tableView.register(NewPreviewRow.self, forCellReuseIdentifier: NewPreviewRow.identifier)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.separatorStyle = .none
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: 14),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func setupEmptyView() {
        emptyView.translatesAutoresizingMaskIntoConstraints = false
        emptyView.isHidden = true
        view.addSubview(emptyView)

        let iconContainer = UIView()
        iconContainer.backgroundColor = .systemBackground
        iconContainer.layer.cornerRadius = 46
        iconContainer.layer.shadowColor = UIColor.black.cgColor
        iconContainer.layer.shadowOpacity = 0.08
        iconContainer.layer.shadowRadius = 22
        iconContainer.layer.shadowOffset = CGSize(width: 0, height: 10)

        let icon = UIImageView(image: UIImage(systemName: "magnifyingglass.circle"))
        icon.tintColor = .systemGray3
        icon.contentMode = .scaleAspectFit

        let title = UILabel()
        title.text = "No results found"
        title.font = .newslyBold(size: 24)
        title.textAlignment = .center

        let subtitle = UILabel()
        subtitle.text = "Try different keywords or check your spelling."
        subtitle.font = .newslyBody(size: 16)
        subtitle.textColor = .secondaryLabel
        subtitle.textAlignment = .center
        subtitle.numberOfLines = 0

        let clearButton = UIButton(type: .system)
        clearButton.setTitle("Clear Search", for: .normal)
        clearButton.setTitleColor(.white, for: .normal)
        clearButton.backgroundColor = .newslyPrimary
        clearButton.layer.cornerRadius = 20
        clearButton.addTarget(self, action: #selector(clearSearch), for: .touchUpInside)

        let trendingButton = UIButton(type: .system)
        trendingButton.setTitle("View Trending", for: .normal)
        trendingButton.setTitleColor(.newslyPrimary, for: .normal)
        trendingButton.backgroundColor = .newslySubtle
        trendingButton.layer.cornerRadius = 20
        trendingButton.addTarget(self, action: #selector(showTrending), for: .touchUpInside)

        let buttons = UIStackView(arrangedSubviews: [clearButton, trendingButton])
        buttons.axis = .horizontal
        buttons.spacing = 10
        buttons.distribution = .fillEqually

        let popularLabel = UILabel()
        popularLabel.text = "POPULAR TOPICS"
        popularLabel.font = .newslyDetailsBold(size: 12)
        popularLabel.textColor = .secondaryLabel
        popularLabel.textAlignment = .center

        topicsStack.axis = .horizontal
        topicsStack.spacing = 8
        topicsStack.alignment = .center
        topicsStack.distribution = .fillEqually
        ["Technology", "Global Economy", "Climate Change"].forEach { topicsStack.addArrangedSubview(topicButton($0)) }

        [iconContainer, title, subtitle, buttons, popularLabel, topicsStack].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            emptyView.addSubview($0)
        }
        iconContainer.addSubview(icon)
        icon.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            emptyView.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: 40),
            emptyView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            emptyView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            emptyView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            iconContainer.topAnchor.constraint(equalTo: emptyView.topAnchor),
            iconContainer.centerXAnchor.constraint(equalTo: emptyView.centerXAnchor),
            iconContainer.widthAnchor.constraint(equalToConstant: 92),
            iconContainer.heightAnchor.constraint(equalToConstant: 92),
            icon.centerXAnchor.constraint(equalTo: iconContainer.centerXAnchor),
            icon.centerYAnchor.constraint(equalTo: iconContainer.centerYAnchor),
            icon.widthAnchor.constraint(equalToConstant: 50),
            icon.heightAnchor.constraint(equalToConstant: 50),

            title.topAnchor.constraint(equalTo: iconContainer.bottomAnchor, constant: 32),
            title.leadingAnchor.constraint(equalTo: emptyView.leadingAnchor),
            title.trailingAnchor.constraint(equalTo: emptyView.trailingAnchor),
            subtitle.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 14),
            subtitle.leadingAnchor.constraint(equalTo: emptyView.leadingAnchor),
            subtitle.trailingAnchor.constraint(equalTo: emptyView.trailingAnchor),

            buttons.topAnchor.constraint(equalTo: subtitle.bottomAnchor, constant: 32),
            buttons.centerXAnchor.constraint(equalTo: emptyView.centerXAnchor),
            buttons.widthAnchor.constraint(equalToConstant: 280),
            clearButton.heightAnchor.constraint(equalToConstant: 44),

            popularLabel.topAnchor.constraint(equalTo: buttons.bottomAnchor, constant: 58),
            popularLabel.leadingAnchor.constraint(equalTo: emptyView.leadingAnchor),
            popularLabel.trailingAnchor.constraint(equalTo: emptyView.trailingAnchor),

            topicsStack.topAnchor.constraint(equalTo: popularLabel.bottomAnchor, constant: 18),
            topicsStack.leadingAnchor.constraint(equalTo: emptyView.leadingAnchor),
            topicsStack.trailingAnchor.constraint(equalTo: emptyView.trailingAnchor)
        ])
    }

    private func topicButton(_ title: String) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.newslyPrimary, for: .normal)
        button.titleLabel?.font = .newslyBody(size: 14)
        button.backgroundColor = .newslySubtle
        button.layer.cornerRadius = 18
        button.contentEdgeInsets = UIEdgeInsets(top: 8, left: 10, bottom: 8, right: 10)
        button.addTarget(self, action: #selector(topicTapped(_:)), for: .touchUpInside)
        return button
    }

    private func updateState() {
        tableView.isHidden = results.isEmpty
        emptyView.isHidden = !results.isEmpty
        tableView.reloadData()
    }

    @objc private func clearSearch() {
        searchBar.text = ""
        results = allArticles
        updateState()
    }

    @objc private func showTrending() {
        searchBar.text = "Technology"
        results = MockData.search(query: "Technology")
        updateState()
    }

    @objc private func topicTapped(_ sender: UIButton) {
        searchBar.text = sender.currentTitle
        results = MockData.search(query: sender.currentTitle ?? "")
        updateState()
    }
}

extension SearchViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        results = query.isEmpty ? allArticles : MockData.search(query: query)
        updateState()
    }
}

extension SearchViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        results.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let article = results[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: NewPreviewRow.identifier, for: indexPath) as! NewPreviewRow
        cell.configure(source: article.source.uppercased(), title: article.title, image: UIImage(named: article.imageName), timeLine: "• \(article.timeAgoText)")
        cell.setBookmarked(BookmarkManager.shared.isBookmarked(article))
        cell.onBookmarkTapped = {
            if BookmarkManager.shared.isBookmarked(article) {
                BookmarkManager.shared.remove(article)
            } else {
                BookmarkManager.shared.save(article)
            }
            tableView.reloadRows(at: [indexPath], with: .none)
        }
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        150
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let vc = NewsDetailsViewController()
        vc.article = results[indexPath.row]
        vc.hidesBottomBarWhenPushed = true
        navigationController?.pushViewController(vc, animated: true)
    }
}
