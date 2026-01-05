//
//  ViewController.swift
//  CallObjectiveCFromSwift
//
//  Created by Satyabrata Rath on 06/12/24.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        testObjectiveClass().useObjectiveCClass()
    }
    
    class testObjectiveClass {
        func useObjectiveCClass(){
            let objcInstance = MyObjectiveCClass(value: "Call ObjectiveC Property from Swift Project")
            print("Result: \(objcInstance.someProperty)")
            let result = objcInstance.someFunction("Swift Project")
            print("Result: \(result)")
            
        }
    }
}

