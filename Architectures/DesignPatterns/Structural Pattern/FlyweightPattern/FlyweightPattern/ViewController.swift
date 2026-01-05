//
//  ViewController.swift
//  FlyweightPattern
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

class ViewController: UITableViewController {
    var data = Array(1...50).map { "Row \($0)" }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Flyweight"

        // ✅ FLYWEIGHT PATTERN
        // Flyweight shares common parts of an object between multiple contexts
        // to reduce memory usage.
        // UITableView/UICollectionView uses Flyweight by reusing cells
        // instead of creating new ones every time.

        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }

    override func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        // Cells are reused (shared objects) instead of newly allocated
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = data[indexPath.row]
        return cell
    }
}

