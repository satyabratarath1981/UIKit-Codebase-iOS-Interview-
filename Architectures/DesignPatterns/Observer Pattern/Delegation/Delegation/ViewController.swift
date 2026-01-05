//
//  ViewController.swift
//  Delegation
//
//  Created by Satyabrata Rath on 25/08/25.
//

import UIKit

class ViewController: UIViewController, UITextFieldDelegate {
    let textField = UITextField()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        textField.frame = CGRect(x: 50, y: 100, width: 250, height: 40)
        textField.placeholder = "Type here..."
        textField.borderStyle = .roundedRect
        view.addSubview(textField)
        
        // ------------------------------------------------
        // OBSERVER PATTERN (Delegation)
        // ------------------------------------------------
        // Definition:
        // Delegation is a specialized one-to-one Observer Pattern
        // where one object (delegate) listens to updates or events
        // from another object (subject).
        //
        // Explanation:
        // Here, the textField notifies its delegate (this VC) when
        // editing begins. The delegate acts as the observer.
        textField.delegate = self
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        print("✏️ TextField editing began - Observer Pattern via Delegate")
    }
}

