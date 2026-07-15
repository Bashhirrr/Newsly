//
//  CategoryNewsViewController.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 31/03/2026.
//

import UIKit

class CategoryNewsViewController: UIViewController {
    
    private let headerView = HeaderView()
    private let offlineHeaderView = OffLineHeaderView()
    private let tableView = UITableView()
    
    private var articles: [Article] = []
    
    var category: String = ""
    

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .newslySubtle
        articles = filteredArticles()
        setupHeaderView()
        setupOfflineHeader()
        setupTableView()
    

        // Do any additional setup after loading the view.
    }
    

    private func setupHeaderView() {
        headerView.translatesAutoresizingMaskIntoConstraints = false
        headerView.configure(title: category, rightButtonIcon: "magnifyingglass")
        headerView.setBackButtonHidden(false)
        headerView.onBackButtonTapped = { [weak self] in self?.navigationController?.popViewController(animated: true) }
        headerView.onRightButtonTapped = { [weak self] in
            let vc = SearchViewController()
            vc.hidesBottomBarWhenPushed = true
            self?.navigationController?.pushViewController(vc, animated: true)
        }
        view.addSubview(headerView)
        
        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 56)
        ])
    }

    private func setupOfflineHeader() {
        offlineHeaderView.translatesAutoresizingMaskIntoConstraints = false
        offlineHeaderView.backgroundColor = .systemBackground
        offlineHeaderView.configure(articlesSaved: articles.count, lastSynced: Date())
        view.addSubview(offlineHeaderView)

        NSLayoutConstraint.activate([
            offlineHeaderView.topAnchor.constraint(equalTo: headerView.bottomAnchor),
            offlineHeaderView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            offlineHeaderView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            offlineHeaderView.heightAnchor.constraint(equalToConstant: 72)
        ])
    }

    private func setupTableView() {
        tableView.register(NewsPreviewRowLarge.self, forCellReuseIdentifier: NewsPreviewRowLarge.identifier)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        tableView.showsVerticalScrollIndicator = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: offlineHeaderView.bottomAnchor, constant: 12),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }

    private func filteredArticles() -> [Article] {
        guard let newsCategory = NewsCategory(rawValue: category) else {
            return MockData.articles
        }
        return MockData.articles(for: newsCategory)
    }
}

extension CategoryNewsViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        articles.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let article = articles[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: NewsPreviewRowLarge.identifier, for: indexPath) as! NewsPreviewRowLarge
        cell.configure(article: article, isBookmarked: BookmarkManager.shared.isBookmarked(article))
        cell.onBookmarkTapped = {
            if BookmarkManager.shared.isBookmarked(article) {
                BookmarkManager.shared.remove(article)
            } else {
                BookmarkManager.shared.save(article)
            }
            tableView.reloadRows(at: [indexPath], with: .none)
        }
        cell.onReadMoreTapped = { [weak self] in
            self?.open(article)
        }
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        430
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        open(articles[indexPath.row])
    }

    private func open(_ article: Article) {
        let vc = NewsDetailsViewController()
        vc.article = article
        vc.hidesBottomBarWhenPushed = true
        navigationController?.pushViewController(vc, animated: true)
    }
}
