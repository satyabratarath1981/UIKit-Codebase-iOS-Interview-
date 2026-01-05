//
//  ViewController.swift
//  ErrorHandlingSwift
//
//  Created by Satyabrata Rath on 25/02/25.
//

import UIKit

// Define possible errors
enum CustomError: Error {
    case invalidInput
    case networkFailure
    case unknown
}

// Function that throws an error
func fetchData(input: String) throws -> String {
    guard !input.isEmpty else { throw CustomError.invalidInput }
    if input == "fail" { throw CustomError.networkFailure }
    return "Data fetched successfully for \(input)"
}

// Function using Result type
func fetchDataWithResult(input: String) -> Result<String, CustomError> {
    guard !input.isEmpty else { return .failure(.invalidInput) }
    return .success("Data fetched: \(input)")
}

class ViewController: UIViewController {
    let textField = UITextField()
    let resultLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    func setupUI() {
        let stackView = UIStackView(arrangedSubviews: [textField, resultLabel])
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)
        
        let fetchButton = UIButton(type: .system)
        fetchButton.setTitle("Fetch Data", for: .normal)
        fetchButton.addTarget(self, action: #selector(handleFetch), for: .touchUpInside)
        
        let fetchResultButton = UIButton(type: .system)
        fetchResultButton.setTitle("Fetch with Result", for: .normal)
        fetchResultButton.addTarget(self, action: #selector(handleFetchWithResult), for: .touchUpInside)
        
        stackView.addArrangedSubview(fetchButton)
        stackView.addArrangedSubview(fetchResultButton)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.8)
        ])
        
        textField.placeholder = "Enter data"
        resultLabel.numberOfLines = 0
    }
    
    @objc func handleFetch() {
        let input = textField.text ?? ""
        
        // Handling errors using do-catch
        do {
            let result = try fetchData(input: input)
            resultLabel.text = result
        } catch CustomError.invalidInput {
            resultLabel.text = "Error: Invalid input."
        } catch CustomError.networkFailure {
            resultLabel.text = "Error: Network failure."
        } catch {
            resultLabel.text = "Error: Unknown error."
        }
    }
    
    @objc func handleFetchWithResult() {
        let input = textField.text ?? ""
        
        let result = fetchDataWithResult(input: input)
        switch result {
        case .success(let data):
            resultLabel.text = data
        case .failure(let error):
            resultLabel.text = "Error: \(error)"
        }
    }
}


