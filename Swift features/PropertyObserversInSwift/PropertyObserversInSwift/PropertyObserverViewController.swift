//
//  ViewController.swift
//  PropertyObserversInSwift
//
//  Created by Satyabrata Rath on 22/01/25.
//

import UIKit

class PropertyObserverViewController: UIViewController {

    // UILabel to display the slider value
    var valueLabel: UILabel!
    
    // UISlider to change the value
    var valueSlider: UISlider!
    
    // A property to observe, with property observers
    var sliderValue: Float = 0.0 {
        willSet {
            // Called before the value changes
            print("Slider value is about to change from \(sliderValue) to \(newValue)")
        }
        didSet {
            // Called after the value changes
            print("Slider value changed from \(oldValue) to \(sliderValue)")
            // Update label text with new value
            valueLabel.text = String(format: "%.2f", sliderValue)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        // Set up the view
        view.backgroundColor = .white
        setupSlider()
        setupLabel()
    }
    
    func setupSlider() {
        // Create and configure slider
        valueSlider = UISlider(frame: CGRect(x: 50, y: 200, width: 300, height: 40))
        valueSlider.minimumValue = 0
        valueSlider.maximumValue = 100
        valueSlider.addTarget(self, action: #selector(sliderChanged(_:)), for: .valueChanged)
        
        view.addSubview(valueSlider)
    }
    
    func setupLabel() {
        // Create and configure label
        valueLabel = UILabel(frame: CGRect(x: 50, y: 150, width: 300, height: 40))
        valueLabel.textAlignment = .center
        valueLabel.text = String(format: "%.2f", sliderValue)
        
        view.addSubview(valueLabel)
    }
    
    // Action called when slider value changes
    @objc func sliderChanged(_ sender: UISlider) {
        // Update the observed property
        sliderValue = sender.value
    }
}

