//
//  ViewController.swift
//  HandleAsyncOperationSwift
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

actor DataStore {
    private var data: String = "No Data Yet"
    
    func updateData(newData: String) {
        data = newData
    }
    
    func fetchData() -> String {
        return data
    }
}

class AsyncViewController: UIViewController {
    
    let segmentedControl = UISegmentedControl(items: ["Completion", "GCD", "Async/Await", "OpQueue"])
    let fetchButton = UIButton(type: .system)
    let retryButton = UIButton(type: .system)
    let resultLabel = UILabel()
    let activityIndicator = UIActivityIndicatorView(style: .large)
    
    var fetchTask: Task<Void, Never>? // To manage async task lifecycle
    let dataStore = DataStore()
    let operationQueue = OperationQueue()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        setupUI()
    }
    
    func setupUI() {
        segmentedControl.selectedSegmentIndex = 0
        
        fetchButton.setTitle("Fetch Data", for: .normal)
        fetchButton.addTarget(self, action: #selector(fetchButtonTapped), for: .touchUpInside)
        
        retryButton.setTitle("Retry", for: .normal)
        retryButton.addTarget(self, action: #selector(fetchButtonTapped), for: .touchUpInside)
        retryButton.isHidden = true
        
        resultLabel.text = "Select a method and press Fetch"
        resultLabel.textAlignment = .center
        resultLabel.numberOfLines = 0
        
        activityIndicator.hidesWhenStopped = true
        
        let stackView = UIStackView(arrangedSubviews: [segmentedControl, fetchButton, retryButton, activityIndicator, resultLabel])
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }
    
    @objc func fetchButtonTapped() {
        activityIndicator.startAnimating()
        resultLabel.text = "Fetching..."
        retryButton.isHidden = true
        
        let selectedIndex = segmentedControl.selectedSegmentIndex
        
        switch selectedIndex {
        case 0:
            fetchDataWithCompletion { result in
                DispatchQueue.main.async {
                    switch result {
                    case .success(let data):
                        self.updateUI(with: data)
                    case .failure:
                        self.showError()
                    }
                }
            }
        case 1:
            fetchDataWithGCD()
        case 2:
            fetchTask = Task {
                do {
                    let data = try await fetchDataWithRetry(retries: 3)
                    await MainActor.run {
                        self.updateUI(with: data)
                    }
                } catch {
                    await MainActor.run {
                        self.showError()
                    }
                }
            }
        case 3:
            fetchDataWithOperationQueue()
        default:
            break
        }
    }
    
    func fetchDataWithCompletion(completion: @escaping (Result<String, Error>) -> Void) {
        DispatchQueue.global().async {
            sleep(2)
            let success = Bool.random()
            if success {
                completion(.success("Data from Completion Handler"))
            } else {
                completion(.failure(NSError(domain: "Network Error", code: 1, userInfo: nil)))
            }
        }
    }
    
    func fetchDataWithGCD() {
        DispatchQueue.global(qos: .background).async {
            sleep(2)
            let success = Bool.random()
            let data = success ? "Data from GCD" : nil
            
            DispatchQueue.main.async {
                if let data = data {
                    self.updateUI(with: data)
                } else {
                    self.showError()
                }
            }
        }
    }
    
    func fetchDataWithRetry(retries: Int) async throws -> String {
        for attempt in 1...retries {
            do {
                return try await fetchDataWithAsyncAwait()
            } catch {
                if attempt == retries {
                    throw error
                }
                try await Task.sleep(nanoseconds: 1_000_000_000)
            }
        }
        throw NSError(domain: "Network Error", code: 2, userInfo: nil)
    }
    
    func fetchDataWithAsyncAwait() async throws -> String {
        try await Task.sleep(nanoseconds: 2_000_000_000)
        if Bool.random() {
            return "Data from async/await"
        } else {
            throw NSError(domain: "Network Error", code: 1, userInfo: nil)
        }
    }
    
    func fetchDataWithOperationQueue() {
        let operation = BlockOperation {
            sleep(2)
            let success = Bool.random()
            let data = success ? "Data from OperationQueue" : nil
            
            OperationQueue.main.addOperation {
                if let data = data {
                    self.updateUI(with: data)
                } else {
                    self.showError()
                }
            }
        }
        operationQueue.addOperation(operation)
    }
    
    func updateUI(with text: String) {
        resultLabel.text = text
        activityIndicator.stopAnimating()
        retryButton.isHidden = true
    }
    
    func showError() {
        resultLabel.text = "Error fetching data. Please try again."
        activityIndicator.stopAnimating()
        retryButton.isHidden = false
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        fetchTask?.cancel()
        operationQueue.cancelAllOperations()
    }
}
