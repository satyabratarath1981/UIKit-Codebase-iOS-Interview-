//
//  ViewController.swift
//  DynamicKeyword
//
//  Created by Satyabrata Rath on 08/12/24.
//


import UIKit


// Key-Value Observing (KVO)

class Person: NSObject
{
    @objc dynamic var age: Int = 0
}


// Runtime Method Resolution

class Animal1: NSObject {
    @objc dynamic func sound1() {
        print("Animal sound")
    }
}

class Animal2: NSObject {
    @objc dynamic func sound2() {
        print("Some generic sound")
    }
}

class Dog: Animal2 {
    override func sound2() {
        print("Bark")
    }
}

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Key-Value Observing (KVO)
        var observation: NSKeyValueObservation?

        let person = Person()
        observation = person.observe(\.age, options: [.old, .new]) { object, change in
            print("Age changed from \(change.oldValue!) to \(change.newValue!)")
        }

        // Accessing `observation` to suppress warning
        if observation != nil {
            print("Observation is active")
        }
        
        person.age = 25
        
        // Runtime Method Resolution
        
        let animal1: AnyObject = Animal1()
        _ = animal1.perform(#selector(Animal1.sound1))
        
        let animal2: Animal2 = Dog()
        animal2.sound2()
        
        // Dynamic with Method Swizzling
        let orginalSelector = #selector(UIViewController.orginalMethod)
        let swizzledSelector = #selector(UIViewController.swizzledMethod)
        
        if let orginalMethod = class_getInstanceMethod(UIViewController.self, orginalSelector),
        let swizzledMethod = class_getInstanceMethod(UIViewController.self, swizzledSelector) {
            method_exchangeImplementations(orginalMethod, swizzledMethod)
        }
        
        let vc = UIViewController()
        vc.orginalMethod()
    }
}

// Dynamic with Method Swizzling

extension UIViewController {
    @objc dynamic func orginalMethod() {
        print("Orginal implementation")
    }
    
    @objc dynamic func swizzledMethod() {
        print("Swizzled implementation")
        // Call the orginal implementation
        self.swizzledMethod()
    }
}
