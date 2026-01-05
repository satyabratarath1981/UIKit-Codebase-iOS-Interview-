//
//  ViewController.swift
//  TypeCastingExample
//
//  Created by Satyabrata Rath on 05/01/25.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    let tableView = UITableView()
    
    // Type casting in Swift is implemented with the is and as operators. is is used to check the type of a value whereas as is used to cast a value to a different type.
    
    let items: [Any] = [
        "Hello Swift!",
        42,
        3.14,
        CustomObject(name: "My Custom Object"),
        true
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Type Casting Example"
        view.backgroundColor = .white
        
        setupTableView()
    }

    func setupTableView() {
        tableView.frame = view.bounds
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        view.addSubview(tableView)
    }
    
    // MARK: - UITableViewDataSource
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let item = items[indexPath.row]
        cell.textLabel?.text = "\(item)"
        return cell
    }
    
    // MARK: - UITableViewDelegate
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let item = items[indexPath.row]
        let typeInfo = getTypeInfo(for: item)
        
        let alert = UIAlertController(title: "Type Casting", message: typeInfo, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    
    }
    
    // Function to check type and perform casting
    func getTypeInfo(for item: Any) -> String {
        var message = "The item is of unknown type."
        
        if item is String {
            message = "The item is a String with value: \(item)"
        } else if item is Int {
            message = "The item is an Int with value: \(item)"
        } else if item is Double {
            message = "The item is an Double with value \(item)"
        } else if let customObject = item as? CustomObject {
            message = "The item is a CustomObject with value: \(customObject)"
        } else if let booleanValue = item as? Bool {
            message = "The item is a Boolean with value: \(booleanValue)"
        }
        
        return message
    }
}

