//
//  ViewController.swift
//  GenericsVSAnyAnyObjectSwift
//
//  Created by Satyabrata Rath on 26/02/25.
//

import UIKit

// MARK: - Model
struct GenericModel<T> {
    let value: T
}

class AnyModel {
    let value: Any
    init(value: Any) {
        self.value = value
    }
}

// MARK: - ViewController
class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    private func setupUI() {
        let genericButton = createButton(title: "Use Generics", action: #selector(useGenerics))
        let anyButton = createButton(title: "Use Any", action: #selector(useAny))
        
        let stackView = UIStackView(arrangedSubviews: [genericButton, anyButton])
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stackView)
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    private func createButton(title: String, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }
    
    @objc private func useGenerics() {
        let intModel = GenericModel(value: 10)
        let stringModel = GenericModel(value: "Hello")
        
        showAlert(message: "Generic Values: \(intModel.value), \(stringModel.value)")
    }
    
    @objc private func useAny() {
        let intModel = AnyModel(value: 10)
        let stringModel = AnyModel(value: "Hello")
        
        showAlert(message: "Any Values: \(intModel.value), \(stringModel.value)")
    }
    
    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Result", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
