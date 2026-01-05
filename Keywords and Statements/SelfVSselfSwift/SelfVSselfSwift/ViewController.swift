//
//  ViewController.swift
//  SelfVSselfSwift
//
//  Created by Satyabrata Rath on 26/02/25.
//

import UIKit

// Protocol demonstrating Self as a type requirement
protocol ExampleProtocol {
    static func createInstance() -> Self
}

// Class demonstrating self and Self
class ExampleClass: ExampleProtocol {
    var value: Int
    
    required init(value: Int) {
        self.value = value  // self refers to the instance property
    }
    
    func showValue() -> String {
        return "Instance Value: \(self.value)"  // self used for clarity
    }
    
    static func createInstance() -> Self {
        return Self(value: 10) // Self refers to the type itself
    }
}

class ViewController: UIViewController {
    let label = UILabel()
    let button1 = UIButton(type: .system)
    let button2 = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        label.text = "Press a button"
        label.textAlignment = .center
        label.frame = CGRect(x: 50, y: 100, width: 300, height: 50)
        view.addSubview(label)
        
        button1.setTitle("Use self", for: .normal)
        button1.frame = CGRect(x: 50, y: 200, width: 200, height: 50)
        button1.addTarget(self, action: #selector(useSelf), for: .touchUpInside)
        view.addSubview(button1)
        
        button2.setTitle("Use Self", for: .normal)
        button2.frame = CGRect(x: 50, y: 300, width: 200, height: 50)
        button2.addTarget(self, action: #selector(useSelfType), for: .touchUpInside)
        view.addSubview(button2)
    }
    
    @objc func useSelf() {
        let instance = ExampleClass(value: 42)
        label.text = instance.showValue()
    }
    
    @objc func useSelfType() {
        let instance = ExampleClass.createInstance()
        label.text = instance.showValue()
    }
}


