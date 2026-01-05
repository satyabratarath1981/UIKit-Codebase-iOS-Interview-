//
//  ViewController.swift
//  UnitTestingAPISwift
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

// API Service Protocol for Dependency Injection
protocol APIService {
    func fetchData(completion: @escaping (Result<String, Error>) -> Void)
}

// Concrete API Service
class NetworkService: APIService {
    func fetchData(completion: @escaping (Result<String, Error>) -> Void) {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/todos/1") else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data, let responseString = String(data: data, encoding: .utf8) else {
                completion(.failure(NSError(domain: "Invalid Data", code: -1, userInfo: nil)))
                return
            }
            
            completion(.success(responseString))
        }.resume()
    }
}

// ViewController
class ViewController: UIViewController {
    class ViewController: UIViewController {
        let apiService: APIService
        
        // Default initializer
        override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
            self.apiService = NetworkService()
            super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        }
        
        // Custom initializer
        init(apiService: APIService) {
            self.apiService = apiService
            super.init(nibName: nil, bundle: nil)
        }
        
        required init?(coder: NSCoder) {
            self.apiService = NetworkService()
            super.init(coder: coder)
        }
        
        
        override func viewDidLoad() {
            super.viewDidLoad()
            view.backgroundColor = .white
            fetchAPIData()
        }
        
        func fetchAPIData() {
            apiService.fetchData { result in
                switch result {
                case .success(let data):
                    print("Success: \(data)")
                case .failure(let error):
                    print("Error: \(error.localizedDescription)")
                }
            }
        }
    }
}

// MARK: - Unit Tests
class MockAPIService: APIService {
    var shouldReturnError = false
    
    func fetchData(completion: @escaping (Result<String, Error>) -> Void) {
        if shouldReturnError {
            completion(.failure(NSError(domain: "Mock Error", code: -1, userInfo: nil)))
        } else {
            completion(.success("{\"title\": \"Mocked API Response\"}"))
        }
    }
}


