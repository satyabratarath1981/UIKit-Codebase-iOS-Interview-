//
//  ViewController.swift
//  AdaptorPattern
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

class ViewController: UITableViewController {
    var data = ["Item 1", "Item 2", "Item 3"]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Adapter"

        // ✅ ADAPTER PATTERN
        // The Adapter converts one interface into another
        // so classes can work together that otherwise couldn't.
        // Example: UIRefreshControl is designed for scroll views,
        // but it "adapts" nicely into UITableView/UICollectionView.

        let refresh = UIRefreshControl()
        refresh.addTarget(self, action: #selector(refreshData), for: .valueChanged)
        self.refreshControl = refresh // Adapter in action
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }

    override func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        let cell = UITableViewCell(style: .default, reuseIdentifier: "cell")
        cell.textLabel?.text = data[indexPath.row]
        return cell
    }

    @objc func refreshData() {
        // Simulate adding new data
        data.append("New Item \(data.count + 1)")
        tableView.reloadData()
        refreshControl?.endRefreshing()
    }
}

