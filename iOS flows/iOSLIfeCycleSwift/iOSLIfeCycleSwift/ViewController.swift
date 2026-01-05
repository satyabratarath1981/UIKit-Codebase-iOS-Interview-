//
//  ViewController.swift
//  iOSLIfeCycleSwift
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

class ViewController: UIViewController {
    let logTextView = UITextView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupLogTextView()
        logEvent("View Loaded")
    }
    
    func setupLogTextView() {
        logTextView.translatesAutoresizingMaskIntoConstraints = false
        logTextView.isEditable = false
        logTextView.font = UIFont.systemFont(ofSize: 16)
        view.addSubview(logTextView)
        
        NSLayoutConstraint.activate([
            logTextView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            logTextView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            logTextView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            logTextView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    func logEvent(_ event: String) {
        let timestamp = DateFormatter.localizedString(from: Date(), dateStyle: .none, timeStyle: .medium)
        logTextView.text += "\(timestamp): \(event)\n"
    }
}


