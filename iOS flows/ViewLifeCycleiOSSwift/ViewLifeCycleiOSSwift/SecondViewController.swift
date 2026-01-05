//
//  Life.swift
//  ViewLifeCycleiOSSwift
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

class SecondViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .lightGray
        let backButton = UIButton(type: .system)
        backButton.setTitle("Go Back", for: .normal)
        backButton.frame = CGRect(x: 50, y: 100, width: 200, height: 50)
        backButton.addTarget(self, action: #selector(dismissSelf), for: .touchUpInside)
        view.addSubview(backButton)
    }
    
    @objc private func dismissSelf() {
        dismiss(animated: true, completion: nil)
    }
}
