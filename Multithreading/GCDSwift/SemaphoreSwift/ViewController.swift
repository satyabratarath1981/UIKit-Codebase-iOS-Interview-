//
//  ViewController.swift
//  SemaphoreSwift
//
//  Created by Satyabrata Rath on 17/08/25.
//

import UIKit

//Imagine you have a photo gallery app where users can refresh images. You don’t want to flood the server with too many requests at once, so you’ll use a semaphore to limit concurrent downloads (say, only 2 at a time).

//Key Points in This Example:
//   1.    DispatchSemaphore(value: 2) → allows only 2 downloads at a time.
//   2.    semaphore.wait() → acquires a “permit” before downloading.
//   3.    semaphore.signal() (inside defer) → releases permit after download completes.
//   4.    Keeps UI responsive while controlling parallelism.


class ViewController: UIViewController {

    private let resultLabel = UILabel()
        private let refreshButton = UIButton(type: .system)
        
        // Semaphore allowing only 2 concurrent tasks
        private let semaphore = DispatchSemaphore(value: 2)
        
        override func viewDidLoad() {
            super.viewDidLoad()
            view.backgroundColor = .white
            setupUI()
        }
        
        private func setupUI() {
            resultLabel.text = "Press Refresh to download images"
            resultLabel.textAlignment = .center
            resultLabel.numberOfLines = 0
            
            refreshButton.setTitle("Refresh Images", for: .normal)
            refreshButton.addTarget(self, action: #selector(refreshTapped), for: .touchUpInside)
            
            let stack = UIStackView(arrangedSubviews: [resultLabel, refreshButton])
            stack.axis = .vertical
            stack.spacing = 20
            stack.translatesAutoresizingMaskIntoConstraints = false
            
            view.addSubview(stack)
            
            NSLayoutConstraint.activate([
                stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
                stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
            ])
        }
        
        @objc private func refreshTapped() {
            resultLabel.text = "Downloading images...\n"
            
            let urls = [
                "https://picsum.photos/200/300",
                "https://picsum.photos/201/300",
                "https://picsum.photos/202/300",
                "https://picsum.photos/203/300",
                "https://picsum.photos/204/300"
            ]
            
            let queue = DispatchQueue.global(qos: .background)
            
            for (index, urlString) in urls.enumerated() {
                queue.async {
                    self.downloadImage(from: urlString, index: index + 1)
                }
            }
        }
        
        private func downloadImage(from urlString: String, index: Int) {
            // Wait for semaphore availability
            semaphore.wait()
            
            defer { semaphore.signal() } // Always release permit
            
            if let url = URL(string: urlString),
               let data = try? Data(contentsOf: url) {
                DispatchQueue.main.async {
                    self.resultLabel.text?.append("✅ Image \(index) downloaded\n")
                }
            } else {
                DispatchQueue.main.async {
                    self.resultLabel.text?.append("❌ Failed to download Image \(index)\n")
                }
            }
        }
}

