//
//  NotificationViewController.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 18/03/2026.
//

import UIKit

class NotificationViewController: UIViewController {
    
    private let headerView = HeaderView()
    
    private let tableView = UITableView(frame: .zero, style: .grouped)
    
    
    private var allNotifications: [AppNotification] = MockData.notifications
    
    private var groupedNotifications: [(header: String, items: [AppNotification])] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        setupHeaderView()
        setupTableView()
        groupNotifications()
        

        // Do any additional setup after loading the view.
    }
    

    private func setupHeaderView() {
        headerView.translatesAutoresizingMaskIntoConstraints = false
        headerView.configure(title: "Notifications", rightButtonIcon: "ellipsis")
        headerView.setBackButtonHidden(false)
        headerView.onBackButtonTapped = { [weak self] in self?.navigationController?.popViewController(animated: true) }
        headerView.onRightButtonTapped = { [weak self] in self?.markAllAsRead() }
        view.addSubview(headerView)
        
        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 56)
        ])
    }
    
    private func setupTableView() {
        tableView.isScrollEnabled = true
        view.addSubview(tableView)
        
        tableView.translatesAutoresizingMaskIntoConstraints = false
                NSLayoutConstraint.activate([
                    
                    tableView.topAnchor.constraint(equalTo: headerView.bottomAnchor),
                    tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                    tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                    tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
                ])
        
        tableView.backgroundColor = .clear
        tableView.sectionHeaderTopPadding = 0
        tableView.separatorStyle = .none
        tableView.register(NotificationSectionHeader.self, forHeaderFooterViewReuseIdentifier: NotificationSectionHeader.identifier)
        tableView.register(NotificationTableViewCell.self, forCellReuseIdentifier: NotificationTableViewCell.identifier)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.contentInsetAdjustmentBehavior = .never
        tableView.showsVerticalScrollIndicator = false
        
    }
    
    private func groupNotifications() {
        let calendar = Calendar.current
        var groups: [(header: String, items: [AppNotification])] = []
        var grouped: [String: [AppNotification]] = [:]
        var order: [String] = []

        for notification in allNotifications {
            let header: String
            
            if calendar.isDateInToday(notification.date) {
                header = "Today"
            } else if calendar.isDateInYesterday(notification.date) {
                header = "Yesterday"
            } else {
                // formats older dates as "March 19" etc
                let formatter = DateFormatter()
                formatter.dateFormat = "MMMM d"
                header = formatter.string(from: notification.date)
            }
            
            if grouped[header] == nil {
                order.append(header)  // track insertion order
                grouped[header] = []
            }
            grouped[header]?.append(notification)
        }

        for key in order {
            groups.append((header: key, items: grouped[key] ?? []))
        }
        
        groupedNotifications = groups
    }

    private func markAllAsRead() {
        allNotifications = allNotifications.map {
            var notification = $0
            notification.isRead = true
            return notification
        }
        groupNotifications()
        tableView.reloadData()
    }

}

extension NotificationViewController: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return groupedNotifications.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return groupedNotifications[section].items.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let notification = groupedNotifications[indexPath.section].items[indexPath.row]
            let cell = tableView.dequeueReusableCell(withIdentifier: NotificationTableViewCell.identifier, for: indexPath) as! NotificationTableViewCell
            cell.configure(
                source: notification.source.uppercased(),
                title: notification.articleTitle.capitalized,
                timeline: notification.timeAgoText,
                image: UIImage(named: notification.imageName),
                isRead: notification.isRead
            )
            return cell
    }

    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let header = tableView.dequeueReusableHeaderFooterView(
            withIdentifier: NotificationSectionHeader.identifier
        ) as! NotificationSectionHeader
        
        header.configure(title: groupedNotifications[section].header)
        return header
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 44
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
    

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        // 1️⃣ Get the tapped notification
            var notification = groupedNotifications[indexPath.section].items[indexPath.row]
            
            // 2️⃣ Mark as read in your flat source array
            if let index = allNotifications.firstIndex(where: { $0.id == notification.id }) {
                allNotifications[index].isRead = true
                notification.isRead = true // also update the local copy
            }
            
            // 3️⃣ Update the grouped array
            groupedNotifications[indexPath.section].items[indexPath.row] = notification
            
            // 4️⃣ Reload only this row
            tableView.reloadRows(at: [indexPath], with: .automatic)
            
            // 5️⃣ Find matching article (your existing code)
            let article = MockData.articles.first { $0.title == notification.articleTitle } ??
                MockData.articles.first { $0.category == notification.category }
            guard let article else { return }
        
        let vc = NewsDetailsViewController()
        vc.article = article
        vc.hidesBottomBarWhenPushed = true
        
        navigationController?.pushViewController(vc, animated: true)
    }
    
}
