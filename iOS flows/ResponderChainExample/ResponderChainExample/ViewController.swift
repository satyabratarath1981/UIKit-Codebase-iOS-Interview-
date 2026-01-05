//
//  ViewController.swift
//  ResponderChainExample
//
//  Created by Satyabrata Rath on 10/01/25.
//

import UIKit

class ViewController: UIViewController {
    
    let innerView = ResponderView()
    let middleView = ResponderView()
    let outerView = ResponderView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        // Set up views with hierarchy
        outerView.frame = CGRect(x: 40, y: 100, width: 300, height: 300)
        outerView.backgroundColor = .red
        view.addSubview(outerView)
        
        middleView.frame = CGRect(x: 50, y: 50, width: 200, height: 200)
        middleView.backgroundColor = .green
        outerView.addSubview(middleView)
        
        innerView.frame = CGRect(x: 30, y: 30, width: 100, height: 100)
        innerView.backgroundColor = .blue
        middleView.addSubview(innerView)
        
        // Enable shake gestures
        becomeFirstResponder()
        
        // Add a button to test responder chain for action methods
        let button = UIButton(type: .system)
        button.setTitle("Trigger Action", for: .normal)
        button.frame = CGRect(x: 100, y: 450, width: 200, height: 50)
        button.addTarget(self, action: #selector(customAction), for: .touchUpInside)
        view.addSubview(button)
    }
    
    // MARK: - Shake Gesture Handling
    override var canBecomeFirstResponder: Bool {
        return true
    }
    
    override func motionBegan(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        if motion == .motionShake {
            print("Shake gesture detected")
        }
    }
    
    // MARK: - Custom Action
    @objc func customAction() {
        print("ResponderViewController handing custom action")
    }
    
    
}

