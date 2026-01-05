//
//  ViewController.swift
//  AbstractFactory
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

// MARK: - Abstract Factory Pattern Example
// UIStoryboard acts as an Abstract Factory: it can create families of related objects
// (like multiple ViewControllers) without you directly instantiating their concrete classes.

class FirstViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set background color so we can distinguish this screen
        view.backgroundColor = .systemTeal

        // Create a button that navigates to the second view controller
        let button = UIButton(type: .system)
        button.setTitle("Go to Second VC", for: .normal)
        
        // Set button frame (position + size)
        button.frame = CGRect(x: 100, y: 300, width: 200, height: 50)
        
        // Add an action to the button (when tapped, call goToSecondVC)
        button.addTarget(self, action: #selector(goToSecondVC), for: .touchUpInside)
        
        // Add the button to the current view
        view.addSubview(button)
    }

    // MARK: - Navigation Action
    @objc func goToSecondVC() {
        // Create a reference to the storyboard
        // UIStoryboard is the Abstract Factory here:
        // It provides an interface to create ViewControllers defined inside "Main.storyboard"
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        
        // Use the storyboard factory to create an instance of SecondViewController
        // The identifier "SecondVC" must match the Storyboard ID in Interface Builder
        let secondVC = storyboard.instantiateViewController(identifier: "SecondVC")
        
        // Present the newly created VC
        present(secondVC, animated: true)
    }
}

