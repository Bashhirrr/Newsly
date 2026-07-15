//
//  ExploreViewController.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 13/03/2026.
//

import UIKit

class ExploreViewController: UIViewController{
    
    private let titleLabel = UILabel()
    private let sectionLabel = UILabel()
    
    var categorizedArticles: [Article] = MockData.articles
    
    private let searchButton = UIButton()
    
    private let divider = UIView()
    
    private let headerView = HeaderView()
    
    
    // Data for each section — add these as properties on the VC
    private let categoryItems: [(title: String, icon: String)] = [
        ("Technology", "cpu"),
        ("Business",   "briefcase"),
        ("Sports",     "sportscourt"),
        ("Health",     "heart.text.square"),
        ("Science",    "flask"),
        ("Entertainment", "film.stack")
    ]

    private let recommendedItems: [(title: String, icon: String)] = [
        ("World News",    "globe"),
        ("Arts & Culture","paintpalette"),
        ("Latest News", "arrow.2.circlepath.circle")
    ]
    
    var collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
    let tableView = UITableView()
    

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .newslySubtle
        setupHeaderView()
        setupCollectionView()


    }
    
    
    private func setupHeaderView() {
        headerView.translatesAutoresizingMaskIntoConstraints = false
        headerView.configure(title: "Categories", rightButtonIcon: "magnifyingglass")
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
    
    
    private func setupCollectionView() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 12        // space between rows
        layout.minimumInteritemSpacing = 10   // space between columns
        
        // 👇 This adds space between the two sections
        layout.sectionInset = UIEdgeInsets(top: 10, left: 0, bottom: 30, right: 0)

        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .clear
        collectionView.showsVerticalScrollIndicator = false

        collectionView.register(CategoryCardViewCell.self, forCellWithReuseIdentifier: CategoryCardViewCell.identifier)
        collectionView.register(RecommendedViewCell.self, forCellWithReuseIdentifier: RecommendedViewCell.identifier)
        
        // 👇 Register the header
        collectionView.register(
            SectionHeaderView.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
            withReuseIdentifier: SectionHeaderView.identifier
        )

        view.addSubview(collectionView)

        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: headerView.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    

}




extension ExploreViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 2
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return section == 0 ? categoryItems.count : recommendedItems.count
    }
    
    // MARK: - Cells
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.section == 0 {
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: CategoryCardViewCell.identifier,
                for: indexPath
            ) as! CategoryCardViewCell
            
            let item = categoryItems[indexPath.item]
            cell.configure(
                title: item.title,
                icon: UIImage(systemName: item.icon) ?? UIImage()
            )
            return cell
            
        } else {
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: RecommendedViewCell.identifier,
                for: indexPath
            ) as! RecommendedViewCell
            
            let item = recommendedItems[indexPath.item]
            cell.configure(
                title: item.title,
                icon: UIImage(systemName: item.icon) ?? UIImage()
            )
            return cell
        }
    }
    
    // MARK: - Headers
    func collectionView(_ collectionView: UICollectionView,
                        viewForSupplementaryElementOfKind kind: String,
                        at indexPath: IndexPath) -> UICollectionReusableView {
        
        let header = collectionView.dequeueReusableSupplementaryView(
            ofKind: kind,
            withReuseIdentifier: SectionHeaderView.identifier,
            for: indexPath
        ) as! SectionHeaderView
        
        // Different title per section
        header.configure(title: indexPath.section == 0 ? "Categories" : "Recommended for You")
        return header
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
        
        
        if indexPath.section == 0 {
            
            let vc = CategoryNewsViewController()
            vc.category = categoryItems[indexPath.item].title
            vc.hidesBottomBarWhenPushed = true
            navigationController?.pushViewController(vc, animated: true)
            
        } else {
            let vc = SearchViewController()
            vc.hidesBottomBarWhenPushed = true
            navigationController?.pushViewController(vc, animated: true)
        }
        
        
    }
    
    // MARK: - Header Size
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        referenceSizeForHeaderInSection section: Int) -> CGSize {
        return CGSize(width: collectionView.bounds.width, height: 44)
    }
    
    // MARK: - Cell Sizes
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let spacing: CGFloat = 10
        let cardWidth = (collectionView.bounds.width - spacing) / 2

        if indexPath.section == 0 {
            return CGSize(width: cardWidth, height: 140)   // 2-column cards
        } else {
            return CGSize(width: collectionView.bounds.width, height: 85)  // full-width rows
        }
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return section == 0 ? 12 : 1
    }
}
