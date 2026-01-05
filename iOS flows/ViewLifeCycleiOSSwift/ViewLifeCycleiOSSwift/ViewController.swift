//
//  ViewController.swift
//  ViewLifeCycleiOSSwift
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

class ViewController: UIViewController {
    private let lifecycleLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.navigationBar.isHidden = false // Ensure navigation bar is visible
        setupUI()
        logLifecycleEvent("viewDidLoad")
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        logLifecycleEvent("viewWillAppear")
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        logLifecycleEvent("viewDidAppear")
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        logLifecycleEvent("viewWillDisappear")
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        logLifecycleEvent("viewDidDisappear")
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        title = "Lifecycle Demo"
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Next",
            style: .plain,
            target: self,
            action: #selector(openSecondVC)
        )
        
        lifecycleLabel.translatesAutoresizingMaskIntoConstraints = false
        lifecycleLabel.textAlignment = .center
        lifecycleLabel.textColor = .black
        lifecycleLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        view.addSubview(lifecycleLabel)
        
        NSLayoutConstraint.activate([
            lifecycleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            lifecycleLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    private func logLifecycleEvent(_ event: String) {
        print(event)
        lifecycleLabel.text = "Current: \(event)"
    }
    
    @objc private func openSecondVC() {
        let secondVC = SecondViewController()
        navigationController?.pushViewController(secondVC, animated: true)
    }
}




