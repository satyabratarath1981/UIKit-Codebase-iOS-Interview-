//
//  ViewController.swift
//  UnitTestingAPISwiftWithOutDI
//
//  Created by Satyabrata Rath on 25/07/25.
//

import UIKit

// MARK: - NetworkService

// Concrete API Service (No Protocol)

class NetworkService {
    func fetchData(completion: @escaping (Result<String, Error>) -> Void) {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/todos/1") else {
            completion(.failure(NSError(domain: "Invalid URL", code: -1)))
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data,
                  let responseString = String(data: data, encoding: .utf8) else {
                completion(.failure(NSError(domain: "Invalid Data", code: -2)))
                return
            }

            completion(.success(responseString))
        }.resume()
    }
}
// ViewController using concrete NetworkService directly

// MARK: - ViewController
//class ViewController: UIViewController {
//    let networkService = NetworkService() // Hard-coded dependency, No protocol, directly tied to implementation
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        view.backgroundColor = .white
//        fetchData()
//    }
//
//    func fetchData() {
//        networkService.fetchData { result in
//            DispatchQueue.main.async {
//                switch result {
//                case .success(let data):
//                    print("Success: \(data)")
//                case .failure(let error):
//                    print("Error: \(error.localizedDescription)")
//                }
//            }
//        }
//    }
//}

class ViewController: UIViewController {
    var networkService: NetworkService = NetworkService() // Still defaults, but swappable

    func fetchData() {
        networkService.fetchData { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let data): print("Success: \(data)")
                case .failure(let error): print("Error: \(error.localizedDescription)")
                }
            }
        }
    }
}
