//
//  RootTabBar.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 13/03/2026.
//

import UIKit

class RootTabBar: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpTabs()

        tabBar.tintColor = .black
        tabBar.unselectedItemTintColor = .gray
        tabBar.backgroundColor = .white
    }
    

    private func setUpTabs() {
        
        
        
        let homeVC = HomePageViewController()
        let exploreVC = ExploreViewController()
        let savedVC = SavedViewController()
        let settingsVC = SettingsViewController()
        
        let homeNav = UINavigationController(rootViewController: homeVC)
        let exploreNav = UINavigationController(rootViewController: exploreVC)
        let savedNav = UINavigationController(rootViewController: savedVC)
        let settingsNav = UINavigationController(rootViewController: settingsVC)
        
        homeVC.tabBarItem = UITabBarItem(
            title: "Home",
            image: UIImage(systemName: "house"),
            selectedImage: UIImage(systemName: "house.fill")
        )
        
        exploreVC.tabBarItem = UITabBarItem(
            title: "Explore",
            image: UIImage(systemName: "magnifyingglass"),
            selectedImage: UIImage(systemName: "magnifyingglass.circle.fill")
        )

        savedVC.tabBarItem = UITabBarItem(
            title: "Saved",
            image: UIImage(systemName: "bookmark"),
            selectedImage: UIImage(systemName: "bookmark.fill")
        )

        settingsVC.tabBarItem = UITabBarItem(
            title: "Settings",
            image: UIImage(systemName: "gearshape"),
            selectedImage: UIImage(systemName: "gearshape.fill")
        )

        viewControllers = [homeNav, exploreNav, savedNav, settingsNav]
    }

}
