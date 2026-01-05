//
//  Person.swift
//  ProtocolCompositionExample
//
//  Created by Satyabrata Rath on 11/01/25.
//

import Foundation

protocol Nameable {
    var name: String { get }
}

protocol Ageable {
    var age: Int { get }
}

protocol IdentifiableEntity: Nameable, Ageable {}

struct Person: IdentifiableEntity {
    let name: String
    let age: Int
}


