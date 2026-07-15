//
//  HomePageViewController.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 12/03/2026.
//

import UIKit

class HomePageViewController: UIViewController {
    
    private let titleLabel = UILabel()
    private let pageLabel = UILabel()
    
    private let searchButton = UIButton()
    private let notificationButton = UIButton()
    
    private let categoryScrollView = UIScrollView()
    private let categoryStackView = UIStackView()
    
    let tableView = UITableView()
    
    private var selectedCategories: Set<Int> = [0]
    
    private var allArticles: [Article] = MockData.articles
    private var displayedArticles: [Article] = MockData.articles
    

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground  // Important so the background isn’t clear
        
//        UserDefaults.standard.removeObject(forKey: "savedArticles")
            
        setupHeader()
        setupCategories()
        setupTableView()

        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }
    

    
    private func setupHeader() {

        titleLabel.text = "Newsly"
        titleLabel.font = UIFont(name: "Georgia-Bold", size: 18)

        pageLabel.text = "Latest News"
        pageLabel.font = UIFont(name: "Georgia-Bold", size: 36)
        pageLabel.textColor = .label

        searchButton.setImage(UIImage(systemName: "magnifyingglass"), for: .normal)
        searchButton.tintColor = .black
        searchButton.backgroundColor = .systemGray5
        searchButton.layer.cornerRadius = 20
        searchButton.addTarget(self, action: #selector(didTapSearch), for: .touchUpInside)
        
        notificationButton.setImage(UIImage(systemName: "bell"), for: .normal)
        notificationButton.tintColor = .black
        notificationButton.backgroundColor = .systemGray5
        notificationButton.layer.cornerRadius = 20
        
        notificationButton.addTarget(self, action: #selector(didTapNotification), for: .touchUpInside)

        [titleLabel, pageLabel, searchButton, notificationButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }

        NSLayoutConstraint.activate([

//            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 6),
            titleLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 90),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

            searchButton.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor),
            searchButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -80),
            searchButton.widthAnchor.constraint(equalToConstant: 40),
            searchButton.heightAnchor.constraint(equalToConstant: 40),

            notificationButton.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor),
            notificationButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            notificationButton.widthAnchor.constraint(equalToConstant: 40),
            notificationButton.heightAnchor.constraint(equalToConstant: 40),
            

            pageLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            pageLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor)
        ])
    }
    
    
    private func setupCategories() {

        categoryScrollView.showsHorizontalScrollIndicator = false

        categoryStackView.axis = .horizontal
        categoryStackView.spacing = 12

        categoryScrollView.translatesAutoresizingMaskIntoConstraints = false
        categoryStackView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(categoryScrollView)
        categoryScrollView.addSubview(categoryStackView)

        NSLayoutConstraint.activate([

            categoryScrollView.topAnchor.constraint(equalTo: pageLabel.bottomAnchor, constant: 20),
            categoryScrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            categoryScrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            categoryScrollView.heightAnchor.constraint(equalToConstant: 40),

            categoryStackView.topAnchor.constraint(equalTo: categoryScrollView.topAnchor),
            categoryStackView.bottomAnchor.constraint(equalTo: categoryScrollView.bottomAnchor),
            categoryStackView.leadingAnchor.constraint(equalTo: categoryScrollView.leadingAnchor),
            categoryStackView.trailingAnchor.constraint(equalTo: categoryScrollView.trailingAnchor),
            categoryStackView.heightAnchor.constraint(equalTo: categoryScrollView.heightAnchor)
        ])

        let categories = ["For You", "Technology", "Business", "Politics", "Entertainment", "Health", "Science", "Travel"]

        for (index, title) in categories.enumerated() {
            let button = createCategoryButton(title: title, selected: index == 0)
            button.tag = index  // 👈 assign a unique tag to identify which button was tapped
            button.addTarget(self, action: #selector(categoryButtonTapped(_:)), for: .touchUpInside)  // 👈 add action
            categoryStackView.addArrangedSubview(button)
        }
    }
    
    private func setupTableView() {
        view.addSubview(tableView)
        
        tableView.translatesAutoresizingMaskIntoConstraints = false
                NSLayoutConstraint.activate([
                    
                    tableView.topAnchor.constraint(equalTo: categoryScrollView.bottomAnchor, constant: 20),
                    tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
                    tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                    tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
                ])
        
        tableView.register(NewPreviewRow.self, forCellReuseIdentifier: NewPreviewRow.identifier)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.contentInsetAdjustmentBehavior = .never
        
    }
    
    
    private func createCategoryButton(title: String, selected: Bool) -> UIButton {

        let button = UIButton(type: .system)

        button.setTitle(title, for: .normal)
        button.titleLabel?.font = UIFont(name: "Georgia", size: 14)
        button.setTitleColor(selected ? .white : UIColor(red: 71/255, green: 85/255, blue: 105/255, alpha: 1), for: .normal)
        button.backgroundColor = selected ? .black : UIColor(red: 241/255, green: 245/255, blue: 249/255, alpha: 1)
        button.layer.cornerRadius = 20
        button.contentEdgeInsets = UIEdgeInsets(top: 8, left: 18, bottom: 8, right: 18)

        return button
    }
    
    
    
    @objc private func categoryButtonTapped(_ sender: UIButton) {
        
        // --- your existing selection logic stays the same ---
        if selectedCategories.contains(sender.tag) {
            selectedCategories.remove(sender.tag)
        } else {
            selectedCategories.insert(sender.tag)
        }
        for case let button as UIButton in categoryStackView.arrangedSubviews {
            let isSelected = selectedCategories.contains(button.tag)
            button.setTitleColor(isSelected ? .white : .darkGray, for: .normal)
            button.backgroundColor = isSelected ? .black : UIColor.systemGray5
        }
        
        // --- NEW: filter articles to match selected categories ---
        let categories = NewsCategory.allCases  // same order as your buttons
        
        let selectedCategoryNames = selectedCategories.compactMap { index -> NewsCategory? in
            guard index < categories.count else { return nil }
            return categories[index]
        }
        
        if selectedCategoryNames.contains(.forYou) || selectedCategoryNames.isEmpty {
            displayedArticles = allArticles  // Show everything
        } else {
            displayedArticles = allArticles.filter { selectedCategoryNames.contains($0.category) }
        }
        
        tableView.reloadData()  // Refresh the list
    }
    
    @objc private func didTapNotification() {
        let vc = NotificationViewController()
        vc.hidesBottomBarWhenPushed = true
        navigationController?.pushViewController(vc, animated: true)
    }

    @objc private func didTapSearch() {
        let vc = SearchViewController()
        vc.hidesBottomBarWhenPushed = true
        navigationController?.pushViewController(vc, animated: true)
    }

}

extension HomePageViewController: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return displayedArticles.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let article = displayedArticles[indexPath.section]
            
            // Small row cell
        let cell = tableView.dequeueReusableCell(withIdentifier: NewPreviewRow.identifier, for: indexPath) as! NewPreviewRow
            cell.configure(
                source: "\(article.source.uppercased())",
                title: article.title.capitalized,
                image: UIImage(named: article.imageName),
                timeLine: "• \(article.timeAgoText)"
            )
        
        cell.setBookmarked(BookmarkManager.shared.isBookmarked(article))

        cell.onBookmarkTapped = { [weak self] in
            if BookmarkManager.shared.isBookmarked(article) {
                BookmarkManager.shared.remove(article)
            } else {
                BookmarkManager.shared.save(article)
            }
            // Refresh just this cell
            self?.tableView.reloadRows(at: [indexPath], with: .none)
        }
        
            return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 150
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let selectedArticle = displayedArticles[indexPath.section]
        
        let vc = NewsDetailsViewController()
        vc.article = selectedArticle   // 👈 THIS is the key line
        
        vc.hidesBottomBarWhenPushed = true
        navigationController?.pushViewController(vc, animated: true)
    }
}
