//
//  ViewController.swift
//  OpaqueTypeVSGenericsSwift
//
//  Created by Satyabrata Rath on 26/02/25.
//

import UIKit

/// MARK: - Protocol Definition
protocol Shape {
    var name: String { get }
    init() // Add this initializer requirement
}

// MARK: - Concrete Implementations
struct Circle: Shape {
    var name: String { "Circle" }
    init() {} // Explicit initializer
}

struct Square: Shape {
    var name: String { "Square" }
    init() {} // Explicit initializer
}

// MARK: - Generic Return Type
func getGenericShape<T: Shape>(_ type: T.Type) -> T {
    return type.init() // Now works because Shape requires init()
}

// MARK: - Opaque Return Type (some Shape)
func getOpaqueShape() -> some Shape {
    return Circle() // Always returns a Circle, but hides the exact type
}

// MARK: - ViewController
class ViewController: UIViewController {
    let resultLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    func setupUI() {
        let opaqueButton = UIButton(type: .system)
        opaqueButton.setTitle("Get Opaque Shape", for: .normal)
        opaqueButton.addTarget(self, action: #selector(showOpaqueShape), for: .touchUpInside)
        
        let genericButton = UIButton(type: .system)
        genericButton.setTitle("Get Generic Shape", for: .normal)
        genericButton.addTarget(self, action: #selector(showGenericShape), for: .touchUpInside)
        
        resultLabel.textAlignment = .center
        resultLabel.numberOfLines = 0
        
        let stackView = UIStackView(arrangedSubviews: [opaqueButton, genericButton, resultLabel])
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    @objc func showOpaqueShape() {
        let shape = getOpaqueShape()
        resultLabel.text = "Opaque Shape: \(shape.name)"
    }
    
    @objc func showGenericShape() {
        let shape = getGenericShape(Square.self)
        resultLabel.text = "Generic Shape: \(shape.name)"
    }
}



