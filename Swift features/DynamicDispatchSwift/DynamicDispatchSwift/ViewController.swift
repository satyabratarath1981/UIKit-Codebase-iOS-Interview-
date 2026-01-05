//
//  ViewController.swift
//  DynamicDispatchSwift
//
//  Created by Satyabrata Rath on 26/02/25.
//

import UIKit

// MARK: - Swift Dynamic Dispatch Example

class BaseClass {
    func regularMethod() {
        print("BaseClass - Regular Method")
    }
    
    dynamic func dynamicMethod() {
        print("BaseClass - Dynamic Method")
    }
}

class SubClass: BaseClass {
    override func regularMethod() {
        print("SubClass - Overridden Regular Method")
    }
    
    override func dynamicMethod() {
        print("SubClass - Overridden Dynamic Method")
    }
}

// MARK: - Objective-C Dynamic Dispatch Example

@objc class ObjcBaseClass: NSObject {
    @objc dynamic func dynamicMethod() {
        print("ObjcBaseClass - Dynamic Method")
    }
}

class ObjcSubClass: ObjcBaseClass {
    override func dynamicMethod() {
        print("ObjcSubClass - Overridden Dynamic Method")
    }
}

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let base = BaseClass()
        let sub = SubClass()
        
        base.regularMethod()
        sub.regularMethod()
        
        base.dynamicMethod()
        sub.dynamicMethod()
        
        let objcBase = ObjcBaseClass()
        let objcSub = ObjcSubClass()
        
        objcBase.dynamicMethod()
        objcSub.dynamicMethod()
    }
}

// Run this in a UIKit project with a ViewController to see dynamic dispatch in action.


