//
//  ViewController.swift
//  FunctionBuilderInSwift
//
//  Created by Satyabrata Rath on 26/02/25.
//

import UIKit

@resultBuilder
struct ViewBuilder {
    static func buildBlock(_ views: UIView...) -> [UIView] {
        return views
    }
}

class FunctionBuilderViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        let stackView = createStackView {
            createLabel(text: "Hello, Function Builders!")
            createButton(title: "Tap Me", action: #selector(buttonTapped))
        }
        
        view.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    @objc func buttonTapped() {
        print("Button tapped!")
    }
    
    func createStackView(@ViewBuilder views: () -> [UIView]) -> UIStackView {
        let stackView = UIStackView(arrangedSubviews: views())
        stackView.axis = .vertical
        stackView.spacing = 10
        return stackView
    }
    
    func createLabel(text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.textAlignment = .center
        return label
    }
    
    func createButton(title: String, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }
}


