//
//  ViewController.swift
//  DeferStatementSwift
//
//  Created by Satyabrata Rath on 26/02/25.
//

import UIKit

class DeferDemoViewController: UIViewController {
    
    private let logLabel = UILabel()
    private let executeButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        logLabel.numberOfLines = 0
        logLabel.textAlignment = .center
        logLabel.frame = CGRect(x: 20, y: 100, width: view.bounds.width - 40, height: 200)
        view.addSubview(logLabel)
        
        executeButton.setTitle("Execute Defer", for: .normal)
        executeButton.frame = CGRect(x: 50, y: 320, width: view.bounds.width - 100, height: 50)
        executeButton.addTarget(self, action: #selector(executeDeferExample), for: .touchUpInside)
        view.addSubview(executeButton)
    }
    
    @objc private func executeDeferExample() {
        logLabel.text = "Executing...\n"
        deferExample()
    }
    
    private func deferExample() {
        log("Start of function")
        
        defer {
            log("Deferred block 1")
        }
        
        defer {
            log("Deferred block 2")
        }
        
        log("Middle of function")
        
        defer {
            log("Deferred block 3")
        }
        
        log("End of function")
    }
    
    private func log(_ message: String) {
        logLabel.text = (logLabel.text ?? "") + message + "\n"
    }
}



