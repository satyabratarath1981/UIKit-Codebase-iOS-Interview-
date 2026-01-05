//
//  ViewController.swift
//  DeadlockVSRaceConditions
//
//  Created by Satyabrata Rath on 22/07/25.
//

import UIKit

class ViewController: UIViewController {
    
    // UI Elements
    private let statusLabel = UILabel()
    private let deadlockButton = UIButton(type: .system)
    private let raceButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI() // Set up the user interface
    }

    // MARK: - UI Setup

    private func setupUI() {
        view.backgroundColor = .white

        // Configure status label
        statusLabel.text = "Tap a button to simulate"
        statusLabel.textAlignment = .center
        statusLabel.numberOfLines = 0

        // Configure deadlock button
        deadlockButton.setTitle("Cause Deadlock", for: .normal)
        deadlockButton.addTarget(self, action: #selector(causeDeadlock), for: .touchUpInside)

        // Configure race condition button
        raceButton.setTitle("Cause Race Condition", for: .normal)
        raceButton.addTarget(self, action: #selector(causeRaceCondition), for: .touchUpInside)

        // Stack view to arrange UI components vertically
        let stack = UIStackView(arrangedSubviews: [statusLabel, deadlockButton, raceButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        // Center the stack view
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -20)
        ])
    }

    // MARK: - Deadlock Simulation

    @objc private func causeDeadlock() {
        statusLabel.text = "Simulating Deadlock... Check console!"

        // Create two serial queues to simulate two threads
        let queue1 = DispatchQueue(label: "com.example.queue1")
        let queue2 = DispatchQueue(label: "com.example.queue2")

        // Create two locks (resources)
        let lock1 = NSLock()
        let lock2 = NSLock()

        // Thread 1: locks lock1 then waits for lock2
        queue1.async {
            lock1.lock()
            print("Queue1 acquired Lock1")
            sleep(1) // Simulate processing delay
            lock2.lock() // This will wait if lock2 is held by another thread
            print("Queue1 acquired Lock2")
            lock2.unlock()
            lock1.unlock()
        }

        // Thread 2: locks lock2 then waits for lock1
        queue2.async {
            lock2.lock()
            print("Queue2 acquired Lock2")
            sleep(1) // Simulate processing delay
            lock1.lock() // This will wait if lock1 is held
            print("Queue2 acquired Lock1")
            lock1.unlock()
            lock2.unlock()
        }

        // Result: Both threads are waiting for each other's lock → deadlock
    }

    // MARK: - Race Condition Simulation

    @objc private func causeRaceCondition() {
        statusLabel.text = "Simulating Race Condition..."

        // Shared object with no thread safety
        class Counter {
            var value = 0
        }

        let counter = Counter()
        let group = DispatchGroup()
        let queue = DispatchQueue.global(qos: .userInitiated)

        // Start 1000 tasks to increment the counter concurrently
        for _ in 1...1000 {
            group.enter()
            queue.async {
                let oldValue = counter.value
                counter.value = oldValue + 1 // Unsafe! Multiple threads reading & writing
                group.leave()
            }
        }

        // Notify when all tasks complete
        group.notify(queue: .main) {
            // Expected: 1000 — but often you'll get a lower number due to race condition
            self.statusLabel.text = "Final counter: \(counter.value) (Expected: 1000)"
            print("Final counter: \(counter.value)")
        }
    }
}
