//
//  MySwift.swift
//  CallSwiftFromObjectiveC
//
//  Created by Satyabrata Rath on 06/12/24.
//

import Foundation

@objc class MySwift: NSObject {
    @objc var swiftProperty: AnyObject = NSString(string: "Call Swift Property from ObjectiveC Project")
    @objc override init() {
        
    }
    @objc func swiftFunction(swiftArgument: NSObject) -> String {
        let returnValue = "Call Swift Function from \(swiftArgument)"
        return returnValue
        
    }
}
