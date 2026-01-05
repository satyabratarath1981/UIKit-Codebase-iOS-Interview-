//
//  ViewController.swift
//  ThrowVSReThrowSwift
//
//  Created by Satyabrata Rath on 26/02/25.
//

import UIKit

enum CustomError: Error {
    case invalidOperation
}

struct ThrowableOperation {
    func performThrowing() throws {
        throw CustomError.invalidOperation
    }
}

struct RethrowableOperation {
    func performRethrowing(_ operation: () throws -> Void) rethrows {
        try operation()
    }
}

class ViewController: UIViewController {
    let throwable = ThrowableOperation()
    let rethrowable = RethrowableOperation()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupButtons()
    }
    
    private func setupButtons() {
        let throwsButton = UIButton(type: .system)
        throwsButton.setTitle("Test throws", for: .normal)
        throwsButton.addTarget(self, action: #selector(handleThrows), for: .touchUpInside)
        
        let rethrowsButton = UIButton(type: .system)
        rethrowsButton.setTitle("Test rethrows", for: .normal)
        rethrowsButton.addTarget(self, action: #selector(handleRethrows), for: .touchUpInside)
        
        let stackView = UIStackView(arrangedSubviews: [throwsButton, rethrowsButton])
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stackView)
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    @objc private func handleThrows() {
        do {
            try throwable.performThrowing()
        } catch {
            showAlert(title: "Throws Example", message: "Caught an error: \(error)")
        }
    }
    
    @objc private func handleRethrows() {
        do {
            try rethrowable.performRethrowing {
                try throwable.performThrowing()
            }
        } catch {
            showAlert(title: "Rethrows Example", message: "Caught an error: \(error)")
        }
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}


