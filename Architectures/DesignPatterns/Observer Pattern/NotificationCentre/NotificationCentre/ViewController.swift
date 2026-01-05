//
//  ViewController.swift
//  NotificationCentre
//
//  Created by Satyabrata Rath on 25/08/25.
//

import UIKit

class ViewController: UIViewController {
    let textField = UITextField()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        setupTextField()
        
        // ------------------------------------------------
        // OBSERVER PATTERN (NotificationCenter)
        // ------------------------------------------------
        // Definition:
        // NotificationCenter is a centralized hub where multiple
        // observers can subscribe to notifications broadcasted
        // by different parts of the app.
        //
        // Explanation:
        // Here, this view controller is observing the "keyboard will show"
        // event. Whenever the keyboard appears, NotificationCenter notifies
        // all observers (including this one).
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )
    }
    
    func setupTextField() {
        textField.frame = CGRect(x: 50, y: 150, width: 250, height: 40)
        textField.placeholder = "Tap here to open keyboard"
        textField.borderStyle = .roundedRect
        view.addSubview(textField)
    }
    
    @objc func keyboardWillShow(notification: Notification) {
        print("🔔 Keyboard will show - Observer Pattern via NotificationCenter")
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}
