//
//  ViewController.swift
//  CustomOperator
//
//  Created by Satyabrata Rath on 08/12/24.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // infix operator +
        
        let firstName = "Satyabrata"
        let lastName = "Rath"
        let fullName = firstName + lastName
        print(fullName)
        
        // prefix operator ++
        let number = 5
        let incrementedNumber = ++number
        print(incrementedNumber)
    }
}

// infix operator +
extension String {
    static func + (lhs: String, rhs: String) -> String {
        return lhs.appending(" ").appending(rhs)
    }
}

// prefix operator ++
extension Int {
    prefix static func ++ (_ value: Int) -> Int {
        return value + 1
    }
}
