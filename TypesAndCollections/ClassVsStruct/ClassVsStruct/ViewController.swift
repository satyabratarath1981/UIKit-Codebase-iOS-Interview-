//
//  ViewController.swift
//  ClassVsStruct
//
//  Created by Satyabrata Rath on 25/08/25.
//

import UIKit

/// ------------------------------------------------------
/// 🔹 Basic Difference: Class vs Struct in Swift
/// ------------------------------------------------------
/// CLASS (Reference Type)
/// - Stored in HEAP memory
/// - Supports INHERITANCE
/// - Has IDENTITY (shared instance can be mutated anywhere)
/// - Assigned by REFERENCE (changes reflect everywhere)
///
/// STRUCT (Value Type)
/// - Stored in STACK memory (or inline inside objects)
/// - No inheritance (only protocol conformance)
/// - No identity, just holds data
/// - Assigned by VALUE (copied on assignment)
/// ------------------------------------------------------
/// 🔹 UIKit Usage
/// ------------------------------------------------------
/// UIKit uses:
/// - CLASSES → For UI components (UIView, UIButton, UILabel, UIViewController)
///   Because they need inheritance, lifecycle, and shared identity.
/// - STRUCTS → For lightweight geometry and layout (CGRect, CGSize, CGPoint)
///   Because they are just data containers and copying is safe.
/// ------------------------------------------------------
class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        // MARK: - Create a vertical stack view to avoid overlapping
        // Using UIStackView so all labels/views are arranged neatly
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.alignment = .center
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)
        
        // Constrain stackView to edges
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
        
        
        // MARK: - Title
        let titleLabel = UILabel()
        titleLabel.text = "UIKit: Class vs Struct"
        titleLabel.font = .boldSystemFont(ofSize: 22)
        stackView.addArrangedSubview(titleLabel)
        
        
        // MARK: - Class Example (UIView is a Class / Reference Type)
        let classLabel = UILabel()
        classLabel.text = "Class Example → UIView (Reference Type)"
        classLabel.font = .systemFont(ofSize: 18, weight: .medium)
        stackView.addArrangedSubview(classLabel)
        
        // Create a UIView (blue square)
        let view1 = UIView(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
        view1.backgroundColor = .blue
        stackView.addArrangedSubview(view1)
        
        // Assign to another variable → both reference same memory
        let view2 = view1
        view2.backgroundColor = .red
        
        // ✅ Since UIView is a CLASS:
        //    view1 and view2 are just references to the SAME object.
        //    Changing one changes the other.
        let resultClassLabel = UILabel()
        resultClassLabel.text = "Result: view1 also turned RED!"
        resultClassLabel.textColor = .red
        resultClassLabel.numberOfLines = 0
        resultClassLabel.textAlignment = .center
        stackView.addArrangedSubview(resultClassLabel)
        
        
        // MARK: - Struct Example (CGRect is a Struct / Value Type)
        let structLabel = UILabel()
        structLabel.text = "Struct Example → CGRect (Value Type)"
        structLabel.font = .systemFont(ofSize: 18, weight: .medium)
        stackView.addArrangedSubview(structLabel)
        
        // Create two rects
        var rect1 = CGRect(x: 0, y: 0, width: 100, height: 50)
        var rect2 = rect1   // rect2 is a COPY (not reference)
        rect2.size.width = 200   // Change rect2 only
        
        // Visualize rect1 (green rectangle)
        let rectView1 = UIView(frame: rect1)
        rectView1.backgroundColor = .green
        stackView.addArrangedSubview(rectView1)
        
        // Visualize rect2 (orange rectangle)
        let rectView2 = UIView(frame: rect2)
        rectView2.backgroundColor = .orange
        stackView.addArrangedSubview(rectView2)
        
        // ✅ Since CGRect is a STRUCT:
        //    rect1 and rect2 are independent.
        //    Changing rect2 does NOT affect rect1.
        let resultStructLabel = UILabel()
        resultStructLabel.text = "Result: rect1 = GREEN (100 width)\nrect2 = ORANGE (200 width)"
        resultStructLabel.textColor = .systemGreen
        resultStructLabel.numberOfLines = 0
        resultStructLabel.textAlignment = .center
        stackView.addArrangedSubview(resultStructLabel)
    }
}
