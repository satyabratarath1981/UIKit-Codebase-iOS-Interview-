//
//  ViewController.swift
//  BridgePattern
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Bridge"

        // ✅ BRIDGE PATTERN
        // Bridge decouples abstraction from implementation.
        // In UIKit, UIView (abstraction) is separated from its
        // implementation details, which are handled by CALayer.
        // UIView forwards drawing/rendering to its CALayer bridge.

        let customView = UIView(frame: CGRect(x: 100, y: 200, width: 150, height: 150))
        customView.backgroundColor = .systemGreen

        // Directly modifying CALayer (implementation side)
        customView.layer.borderColor = UIColor.black.cgColor
        customView.layer.borderWidth = 3
        customView.layer.cornerRadius = 20

        view.addSubview(customView)
    }
}

