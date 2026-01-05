//
//  ViewController.swift
//  NestedTypesSwift
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

// MARK: - Nested Types Example
struct Store {
    struct Product {
        let name: String
        let price: Double
    }
    
    let name: String
    let products: [Product]
}

class Order {
    enum Status: String {
        case pending = "Pending"
        case shipped = "Shipped"
        case delivered = "Delivered"
    }
    
    var status: Status = .pending
    
    func nextStatus() {
        switch status {
        case .pending: status = .shipped
        case .shipped: status = .delivered
        case .delivered: break
        }
    }
}

class ViewController: UIViewController {
    private let order = Order()
    private let statusLabel = UILabel()
    private let updateButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        // Label setup
        statusLabel.text = "Order Status: \(order.status.rawValue)"
        statusLabel.textAlignment = .center
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(statusLabel)
        
        // Button setup
        updateButton.setTitle("Next Status", for: .normal)
        updateButton.addTarget(self, action: #selector(updateStatus), for: .touchUpInside)
        updateButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(updateButton)
        
        // Layout
        NSLayoutConstraint.activate([
            statusLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            statusLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -20),
            updateButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            updateButton.topAnchor.constraint(equalTo: statusLabel.bottomAnchor, constant: 20)
        ])
    }
    
    @objc private func updateStatus() {
        order.nextStatus()
        statusLabel.text = "Order Status: \(order.status.rawValue)"
    }
}

