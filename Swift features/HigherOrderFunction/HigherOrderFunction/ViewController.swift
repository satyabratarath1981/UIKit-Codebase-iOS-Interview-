//
//  ViewController.swift
//  HigherOrderFunction
//
//  Created by Satyabrata Rath on 28/09/23.
//

import UIKit

class ViewController: UIViewController {
    
    let numbers = [2, 5, 3, 9, 15, 12, 8, 17, 20, 11]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("Numbers array : \(numbers)")
        // Map
        let doubleNumbers = numbers.map { $0 * 2 }
        print("Map used for double the each numbers in numbers array : \(doubleNumbers)\n")
        
        // CompactMap
        let numbersWithNil = [5, 15, nil, 3, 9, 12, nil, nil, 17, nil]
        print("Numbers array : \(numbersWithNil)")
        let numbersWithOutNil = numbersWithNil.compactMap { $0 != nil ? $0! * 2 : nil }
        print("CompactMap used for remove nil from numbers array: \(numbersWithOutNil)\n")
        
        //FlatMap
        let marks = [[3.3, 4.5, 5.5], ["a", "5", "3"], [1, 2, 2], [5, 5, 4], [3, 5, 3]]
        print("Numbers array : \(marks)")
        let allMarksFlattened = marks.flatMap { $0 }
        print("flatMap flatten the numbers arrays to one array: \(allMarksFlattened)\n")
        
        print("Numbers array : \(numbers)")
        //Filter
        let filterOver10Numbers = numbers.filter { $0 > 10 }
        print("filter used for get numbers greater than 10 in numbers array: \(filterOver10Numbers)\n")
        
        print("Numbers array : \(numbers)")
        // Reduce
        let sumNumbers = numbers.reduce(1, { $0 * $1 })
        print("reduce used for sum of all numbers: \(sumNumbers)\n")
    }
}
