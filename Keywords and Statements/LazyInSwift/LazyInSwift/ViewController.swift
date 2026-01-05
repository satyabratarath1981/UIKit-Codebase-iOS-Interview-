//
//  ViewController.swift
//  LazyInSwift
//
//  Created by Satyabrata Rath on 13/01/25.
//

import UIKit

class ViewController: UIViewController {
    
    // Lazy property: The label is NOT created until first access
    lazy var lazyLabel: UILabel = {
        print("Lazy label initialized!") // Debug message to show lazy initialization
        let label = UILabel()
        label.text = "This label was created lazily!"
        label.textAlignment = .center
        label.textColor = .white
        label.backgroundColor = .systemBlue
        label.layer.cornerRadius = 8
        label.layer.masksToBounds = true
        label.frame = CGRect(x: 50, y: 200, width: 300, height: 50)
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        
        // Create button
        let button = UIButton(type: .system)
        button.setTitle("Show Lazy Label", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemGreen
        button.layer.cornerRadius = 10
        button.frame = CGRect(x: 100, y: 100, width: 200, height: 50)
        button.addTarget(self, action: #selector(showLabel), for: .touchUpInside)
        
        view.addSubview(button)
    }
    
    @objc func showLabel() {
        if lazyLabel.superview == nil { // Check if the label has been added
            view.addSubview(lazyLabel)
        }
    }
    
}

