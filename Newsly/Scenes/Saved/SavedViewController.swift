//
//  SavedViewController.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 13/03/2026.
//

import UIKit

class SavedViewController: UIViewController {
    
    private let headerView = HeaderView()
    
    private let searchBar: UISearchBar = {
        let bar = UISearchBar()
        bar.placeholder = "Search saved articles"
        bar.searchBarStyle = .minimal
        bar.translatesAutoresizingMaskIntoConstraints = false
        return bar
       
    }()
    
    private let emptyStateIcon: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "bookmark"))
        imageView.tintColor = .gray
        imageView.backgroundColor = .systemGray5
        imageView.contentMode = .scaleAspectFit
        imageView.layer.cornerRadius = 20
        return imageView
    }()
    
    private let emptyStateTitle: UILabel = {
        let label = UILabel()
        label.text = "No saved articles yet"
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        return label
    }()
    
    private let emptyStateDescription: UILabel = {
        let label = UILabel()
        label.text = "Articles you bookmark for offline reading will appear here"
        label.textAlignment = .center
        label.numberOfLines = 2
        label.font = UIFont.systemFont(ofSize: 16, weight: .thin)
        return label
    }()
    
    
    private let emptyStatebutton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Explore News", for: .normal)
        button.tintColor = .white
        button.backgroundColor = .black
        button.layer.cornerRadius = 8
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        return button
    }()
    
    private let emptyStateView: UIView = {
        let view = UIView()
        view.isHidden = true
        return view
    }()
        
    
    
    
    private let tableView = UITableView()
    
    var savedArticles: [Article] = []
    private var filteredArticles: [Article] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        setupHeaderView()
        setupSearchBar()
        setupEmptyState()
        setupTableView()
        
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        savedArticles = BookmarkManager.shared.fetchAll()
        filteredArticles = savedArticles
        tableView.reloadData()
        updateState()
    }
    
    private func setupEmptyState() {
        [emptyStateIcon, emptyStatebutton, emptyStateTitle, emptyStateDescription, emptyStateView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        emptyStateView.addSubview(emptyStateIcon)
        emptyStateView.addSubview(emptyStateTitle)
        emptyStateView.addSubview(emptyStateDescription)
        emptyStateView.addSubview(emptyStatebutton)
        
        view.addSubview(emptyStateView)
        
        emptyStatebutton.addTarget(self, action: #selector(didTapEmptyStateButton), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            emptyStateView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -50),
            emptyStateView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            emptyStateView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            
            emptyStateIcon.topAnchor.constraint(equalTo: emptyStateView.topAnchor),
            emptyStateIcon.centerXAnchor.constraint(equalTo: emptyStateView.centerXAnchor),
            emptyStateIcon.widthAnchor.constraint(equalToConstant: 70),
            emptyStateIcon.heightAnchor.constraint(equalToConstant: 70),
            
            emptyStateTitle.topAnchor.constraint(equalTo: emptyStateIcon.bottomAnchor, constant: 24),
            emptyStateTitle.leadingAnchor.constraint(equalTo: emptyStateView.leadingAnchor),
            emptyStateTitle.trailingAnchor.constraint(equalTo: emptyStateView.trailingAnchor),
            
            emptyStateDescription.topAnchor.constraint(equalTo: emptyStateTitle.bottomAnchor, constant: 12),
            emptyStateDescription.leadingAnchor.constraint(equalTo: emptyStateView.leadingAnchor),
            emptyStateDescription.trailingAnchor.constraint(equalTo: emptyStateView.trailingAnchor),
            
            emptyStatebutton.topAnchor.constraint(equalTo: emptyStateDescription.bottomAnchor, constant: 12),
            emptyStatebutton.leadingAnchor.constraint(equalTo: emptyStateView.leadingAnchor),
            emptyStatebutton.trailingAnchor.constraint(equalTo: emptyStateView.trailingAnchor),
            emptyStatebutton.bottomAnchor.constraint(equalTo: emptyStateView.bottomAnchor)
        ])
        
    }
    
    
    private func setupHeaderView() {
        headerView.translatesAutoresizingMaskIntoConstraints = false
        headerView.configure(title: "Saved Articles", rightButtonIcon: "square.and.pencil")
        view.addSubview(headerView)
        
        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 56)
        ])
    }
    
    private func setupSearchBar() {
        
        if let textField = searchBar.value(forKey: "searchField") as? UITextField {
            textField.backgroundColor = .newslyGray
            textField.font = .newslyDetailsBody(size: 14)
            textField.layer.cornerRadius = 12
            textField.clipsToBounds = true
           
        }
        searchBar.delegate = self
        
        view.addSubview(searchBar)
        
        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: 12),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            searchBar.heightAnchor.constraint(equalToConstant: 60)
        ])
    }
    
    private func setupTableView() {
        view.addSubview(tableView)
        
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        tableView.translatesAutoresizingMaskIntoConstraints = false
                NSLayoutConstraint.activate([
                    
                    tableView.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: 20),
                    tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
                    tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                    tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
                ])
        
        tableView.register(SavedTableViewCell.self, forCellReuseIdentifier: SavedTableViewCell.identifier)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.contentInsetAdjustmentBehavior = .never
    }
    
    @objc private func didTapEmptyStateButton() {
        if let tabBarController = tabBarController,
           let index = tabBarController.viewControllers?.firstIndex(where: {
               ($0 as? UINavigationController)?.viewControllers.first is ExploreViewController
           }) {

            tabBarController.selectedIndex = index
        }
    }

    private func updateState() {
        let hasSavedArticles = !savedArticles.isEmpty
        searchBar.isHidden = !hasSavedArticles
        tableView.isHidden = !hasSavedArticles
        emptyStateView.isHidden = hasSavedArticles
    }
    

}


extension SavedViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredArticles.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let article = filteredArticles[indexPath.row]
            let cell = tableView.dequeueReusableCell(withIdentifier: SavedTableViewCell.identifier, for: indexPath) as! SavedTableViewCell
            cell.configure(
                source: article.source.uppercased(),
                title: article.title.capitalized,
                image: UIImage(named: article.imageName),
                date: (article.timeAgoText)
            )
        cell.onBookmarkTapped = { [weak self] in
            guard let self = self else { return }
            BookmarkManager.shared.remove(article)
            self.savedArticles = BookmarkManager.shared.fetchAll()
            self.filteredArticles = self.savedArticles
            self.tableView.reloadData()
            self.updateState()
        }
        
        
            return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 110
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let selectedArticle = filteredArticles[indexPath.row]
        
        let vc = NewsDetailsViewController()
        vc.article = selectedArticle
        
        vc.hidesBottomBarWhenPushed = true
        navigationController?.pushViewController(vc, animated: true)
    }
    

}


extension SavedViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        filteredArticles = query.isEmpty ? savedArticles : savedArticles.filter {
            $0.title.lowercased().contains(query) ||
            $0.source.lowercased().contains(query) ||
            $0.preview.lowercased().contains(query) ||
            $0.category.rawValue.lowercased().contains(query)
        }
        tableView.reloadData()
    }
}
