//
//  ViewController.swift
//  NSOperationQueue
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

import UIKit

class ViewController: UIViewController {
    
    private let operationQueue = OperationQueue()
    private let statusLabel = UILabel()
    private let startButton = UIButton(type: .system)
    private let cancelButton = UIButton(type: .system)
    private let pauseButton = UIButton(type: .system)
    private let resumeButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        statusLabel.text = "Press Start"
        statusLabel.textAlignment = .center
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(statusLabel)
        
        startButton.setTitle("Start Operations", for: .normal)
        startButton.addTarget(self, action: #selector(startOperations), for: .touchUpInside)
        startButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(startButton)
        
        cancelButton.setTitle("Cancel All", for: .normal)
        cancelButton.addTarget(self, action: #selector(cancelOperations), for: .touchUpInside)
        cancelButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cancelButton)
        
        pauseButton.setTitle("Pause Queue", for: .normal)
        pauseButton.addTarget(self, action: #selector(pauseOperations), for: .touchUpInside)
        pauseButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(pauseButton)
        
        resumeButton.setTitle("Resume Queue", for: .normal)
        resumeButton.addTarget(self, action: #selector(resumeOperations), for: .touchUpInside)
        resumeButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(resumeButton)
        
        let stackView = UIStackView(arrangedSubviews: [startButton, cancelButton, pauseButton, resumeButton])
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            statusLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            statusLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -100),
            
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.topAnchor.constraint(equalTo: statusLabel.bottomAnchor, constant: 20)
        ])
    }
    
    @objc private func startOperations() {
        statusLabel.text = "Running..."
        
        let operation1 = BlockOperation {
            Thread.sleep(forTimeInterval: 2)
            print("Operation 1 completed")
        }
        
        let operation2 = BlockOperation {
            Thread.sleep(forTimeInterval: 3)
            print("Operation 2 completed")
        }
        
        let finalOperation = BlockOperation {
            DispatchQueue.main.async {
                self.statusLabel.text = "All operations completed"
            }
        }
        
        finalOperation.addDependency(operation1)
        finalOperation.addDependency(operation2)
        
        operationQueue.addOperations([operation1, operation2, finalOperation], waitUntilFinished: false)
    }
    
    @objc private func cancelOperations() {
        operationQueue.cancelAllOperations()
        DispatchQueue.main.async {
            self.statusLabel.text = "Operations Cancelled"
        }
    }
    
    @objc private func pauseOperations() {
        operationQueue.isSuspended = true
        DispatchQueue.main.async {
            self.statusLabel.text = "Queue Paused"
        }
    }
    
    @objc private func resumeOperations() {
        operationQueue.isSuspended = false
        DispatchQueue.main.async {
            self.statusLabel.text = "Queue Resumed"
        }
    }
}

