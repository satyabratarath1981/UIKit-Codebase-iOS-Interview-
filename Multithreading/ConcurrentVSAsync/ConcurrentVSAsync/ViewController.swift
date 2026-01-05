//
//  ViewController.swift
//  ConcurrentVSAsync
//
//  Created by Satyabrata Rath on 01/08/25.
//

import UIKit

class ViewController: UIViewController {

    let logTextView = UITextView()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground

        let concurrentButton = UIButton(type: .system)
        concurrentButton.setTitle("Run Concurrent Tasks", for: .normal)
        concurrentButton.addTarget(self, action: #selector(runConcurrentTasks), for: .touchUpInside)

        let asyncButton = UIButton(type: .system)
        asyncButton.setTitle("Run Async Tasks", for: .normal)
        asyncButton.addTarget(self, action: #selector(runAsyncTasks), for: .touchUpInside)

        logTextView.isEditable = false
        logTextView.font = .systemFont(ofSize: 14)

        let stack = UIStackView(arrangedSubviews: [concurrentButton, asyncButton, logTextView])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            logTextView.heightAnchor.constraint(equalToConstant: 300)
        ])
    }

    func log(_ text: String) {
        DispatchQueue.main.async {
            self.logTextView.text += text + "\n"
        }
    }

    // MARK: - Concurrent with DispatchQueue

    @objc func runConcurrentTasks() {
        logTextView.text = "Running concurrent tasks...\n"

        let queue = DispatchQueue(label: "concurrentQueue", attributes: .concurrent)

        queue.async {
            self.log("🔵 Task 1 started")
            sleep(2)
            self.log("🔵 Task 1 finished")
        }

        queue.async {
            self.log("🟢 Task 2 started")
            sleep(1)
            self.log("🟢 Task 2 finished")
        }

        log("⚙️ Main thread is not blocked!")
    }

    // MARK: - Async/Await Tasks

    @objc func runAsyncTasks() {
        logTextView.text = "Running async tasks...\n"

        Task {
            async let task1: () = doAsyncWork(name: "🔴 Task A", seconds: 2)
            async let task2: () = doAsyncWork(name: "🟣 Task B", seconds: 1)

            let _ = await (task1, task2)

            log("✅ Async tasks completed")
        }
    }

    func doAsyncWork(name: String, seconds: UInt32) async {
        log("\(name) started")
        try? await Task.sleep(nanoseconds: UInt64(seconds) * 1_000_000_000)
        log("\(name) finished")
    }
}
