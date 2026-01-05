//
//  ViewController.swift
//  RxSwift
//
//  Created by Satyabrata Rath on 04/03/25.
//

import UIKit
import RxSwift
import RxCocoa

class RxSwiftExampleViewController: UIViewController {
    
    private let disposeBag = DisposeBag() // Memory management for RxSwift
    
    private let textField = UITextField()
    private let label = UILabel()
    private let button = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        textField.borderStyle = .roundedRect
        textField.placeholder = "Enter text"
        
        label.textAlignment = .center
        label.text = "Your text appears here"
        
        button.setTitle("Clear Text", for: .normal)
        
        let stackView = UIStackView(arrangedSubviews: [textField, label, button])
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.8)
        ])
    }
    
    private func setupBindings() {
        // Bind text field input to label
        textField.rx.text
            .orEmpty
            .bind(to: label.rx.text)
            .disposed(by: disposeBag)
        
        // Handle button tap
        button.rx.tap
            .subscribe(onNext: { [weak self] in
                self?.textField.text = ""
                self?.label.text = "Your text appears here"
            })
            .disposed(by: disposeBag)
    }
}
