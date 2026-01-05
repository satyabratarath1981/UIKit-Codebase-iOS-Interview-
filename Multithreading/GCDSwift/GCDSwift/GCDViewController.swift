//
//  ViewController.swift
//  GCDSwift
//
//  Created by Satyabrata Rath on 26/02/25.
//

import UIKit

class GCDViewController: UIViewController {
    let statusLabel = UILabel()
    let activityIndicator = UIActivityIndicatorView(style: .large)
    let startButton = UIButton(type: .system)
    let performGCDButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    private func setupUI() {
        statusLabel.text = "Tap Start to Begin"
        statusLabel.textAlignment = .center
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        
        activityIndicator.hidesWhenStopped = true
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        
        startButton.setTitle("Start Task", for: .normal)
        startButton.addTarget(self, action: #selector(startTask), for: .touchUpInside)
        startButton.translatesAutoresizingMaskIntoConstraints = false
        
        performGCDButton.setTitle("Perform GCD Ops", for: .normal)
        performGCDButton.addTarget(self, action: #selector(handleGCDOperations), for: .touchUpInside)
        performGCDButton.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(statusLabel)
        view.addSubview(activityIndicator)
        view.addSubview(startButton)
        view.addSubview(performGCDButton)
        
        NSLayoutConstraint.activate([
            statusLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            statusLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50),
            
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.topAnchor.constraint(equalTo: statusLabel.bottomAnchor, constant: 20),
            
            startButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            startButton.topAnchor.constraint(equalTo: activityIndicator.bottomAnchor, constant: 20),
            
            performGCDButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            performGCDButton.topAnchor.constraint(equalTo: startButton.bottomAnchor, constant: 20)
        ])
    }
    
    @objc private func startTask() {
        statusLabel.text = "Processing..."
        activityIndicator.startAnimating()
        
        let backgroundQueue = DispatchQueue.global(qos: .userInitiated)
        backgroundQueue.async {
            self.longRunningTask()
        }
    }
    
    private func longRunningTask() {
        let dispatchGroup = DispatchGroup()
        let concurrentQueue = DispatchQueue.global(qos: .utility)
        
        for i in 1...3 {
            dispatchGroup.enter()
            concurrentQueue.async {
                print("Task \(i) started")
                sleep(2)  // Simulating network or CPU task
                print("Task \(i) completed")
                dispatchGroup.leave()
            }
        }
        
        dispatchGroup.notify(queue: DispatchQueue.main) {
            self.statusLabel.text = "Task Completed"
            self.activityIndicator.stopAnimating()
        }
    }
    
    @objc private func handleGCDOperations() {
        performGCDOperations()
    }
    
    private func performGCDOperations() {
        let serialQueue = DispatchQueue(label: "com.example.serialQueue")
        serialQueue.async {
            print("Serial Queue Task 1")
        }
        serialQueue.async {
            print("Serial Queue Task 2")
        }
        
        let concurrentQueue = DispatchQueue(label: "com.example.concurrentQueue", attributes: .concurrent)
        concurrentQueue.async {
            print("Concurrent Queue Task 1")
        }
        concurrentQueue.async {
            print("Concurrent Queue Task 2")
        }
        
        DispatchQueue.main.async {
            print("Main Queue Task")
        }
        
        DispatchQueue.global(qos: .background).asyncAfter(deadline: .now() + 2) {
            print("Delayed Task")
        }
        
        let semaphore = DispatchSemaphore(value: 1)
        DispatchQueue.global().async {
            semaphore.wait()
            print("Semaphore Task 1")
            sleep(1)
            semaphore.signal()
        }
        DispatchQueue.global().async {
            semaphore.wait()
            print("Semaphore Task 2")
            sleep(1)
            semaphore.signal()
        }
        
        let workItem = DispatchWorkItem {
            print("Dispatch Work Item Executed")
        }
        DispatchQueue.global().async(execute: workItem)
    }
}


