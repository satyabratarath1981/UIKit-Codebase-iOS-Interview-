//
//  ViewController.swift
//  OpaqueTypesSwift
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

// Define a Shape protocol
protocol Shape {
    func draw() -> String
}

// Concrete implementations
struct Circle: Shape {
    func draw() -> String {
        return "Drawing a Circle"
    }
}

struct Rectangle: Shape {
    func draw() -> String {
        return "Drawing a Rectangle"
    }
}

// Type-erased wrapper
struct AnyShape: Shape {
    private let _draw: () -> String

    init<S: Shape>(_ shape: S) {
        self._draw = shape.draw
    }

    func draw() -> String {
        return _draw()
    }
}

// Function using opaque return type
func createShape(isCircle: Bool) -> some Shape {
    let shape: Shape = isCircle ? Circle() : Rectangle() // Assign to a protocol type first
    return AnyShape(shape) // Now we return a single concrete type
}

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        
        let shape = createShape(isCircle: Bool.random())
        label.text = shape.draw()
        
        view.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}
