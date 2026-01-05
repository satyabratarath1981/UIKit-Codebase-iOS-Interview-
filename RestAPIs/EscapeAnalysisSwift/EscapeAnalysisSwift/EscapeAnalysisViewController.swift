//
//  ViewController.swift
//  EscapeAnalysisSwift
//
//  Created by Satyabrata Rath on 26/02/25.
//

import UIKit

class EscapeAnalysisViewController: UIViewController {
    
    var escapingClosure: (() -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
        
        testNonEscaping()
        testEscaping()
    }
    
    func setupUI() {
        let button = UIButton(type: .system)
        button.setTitle("Run Test", for: .normal)
        button.addTarget(self, action: #selector(runTest), for: .touchUpInside)
        button.frame = CGRect(x: 100, y: 200, width: 200, height: 50)
        view.addSubview(button)
    }
    
    func testNonEscaping() {
        func performOperation(closure: () -> Void) {
            closure() // Runs immediately
        }
        
        var number = 10
        performOperation {
            number += 5  // Allowed, closure does not escape
            print("Non-escaping closure executed: \(number)")
        }
    }
    
    func testEscaping() {
        func performOperation(closure: @escaping () -> Void) {
            escapingClosure = closure // Captures closure for later execution
        }
        
        var number = 20
        performOperation {
            print("Escaping closure executed: \(number)") // Captures 'number'
        }
        
        escapingClosure?() // Executes later
    }
    
    @objc func runTest() {
        print("Running Escape Analysis Test...")
        escapingClosure?()
    }
}



