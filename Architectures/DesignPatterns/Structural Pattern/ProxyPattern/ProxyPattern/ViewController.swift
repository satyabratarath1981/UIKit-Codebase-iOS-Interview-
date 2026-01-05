//
//  ViewController.swift
//  ProxyPattern
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Proxy"

        // ✅ PROXY PATTERN
        // Proxy provides a surrogate or placeholder for another object.
        // In UIKit, UIAppearance provides a proxy object that lets you
        // configure appearance of all future instances of a component.

        // Example: Setting global button appearance using proxy
        UIButton.appearance().tintColor = .purple

        let button1 = UIButton(type: .system)
        button1.setTitle("Button 1", for: .normal)
        button1.frame = CGRect(x: 100, y: 200, width: 150, height: 50)
        view.addSubview(button1)

        let button2 = UIButton(type: .system)
        button2.setTitle("Button 2", for: .normal)
        button2.frame = CGRect(x: 100, y: 300, width: 150, height: 50)
        view.addSubview(button2)
    }
}
