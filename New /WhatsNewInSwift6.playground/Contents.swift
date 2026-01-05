import UIKit
import Foundation

//1. Complete Concurrency Checking by Default

//  Swift 6 enables complete concurrency checking by default, eliminating many false-positive data race warnings present in earlier versions. This advancement simplifies the adoption of concurrency and enhances code safety.  ￼


actor Counter {
    private var value = 0

    func increment() {
        value += 1
    }

    func getValue() -> Int {
        value
    }
}

let counter = Counter()

Task {
    await counter.increment()
    print(await counter.getValue()) // Output: 1
}

//2. Typed Throws

//Developers can now specify the exact types of errors a function can throw, improving error, handling and code readability. This feature allows for more precise API contracts and better error management.

enum FileError: Error {
    case fileNotFound
    case unreadable
}

func readFile(path: String) throws(FileError) -> String {
    guard path == "valid.txt" else { throw FileError.fileNotFound }
    return "File content"
}

do {
    let content = try readFile(path: "invalid.txt")
    print(content)
} catch let error as FileError {
    print("Error: \(error)") // Output: Error: fileNotFound
}

//3. Foundation Library Reimplementation

//Swift 6 unifies the implementation of the Foundation library across all platforms, providing consistency, robustness, and open-source accessibility. Core types like JSONDecoder, URL, Calendar, and FileManager have been reimplemented in Swift, ensuring cross-platform reliability and performance.  ￼

let json = """
{
    "name": "John",
    "age": 30
}
""".data(using: .utf8)!

struct Person: Codable {
    let name: String
    let age: Int
}

let person = try JSONDecoder().decode(Person.self, from: json)
print(person.name) // Output: John￼

//4. Swift Testing Framework

//A new testing library, Swift Testing, is introduced, designed from the ground up for Swift. It includes expressive APIs, detailed output for test failures, and supports all platforms that Swift officially supports, including Apple platforms, Linux, and Windows.  ￼

//import Testing
//
//@testable import MyApp
//
//test("Addition should return correct sum") {
//    let sum = 2 + 3
//    expect(sum).toEqual(5)
//}

//5. Enhanced Pattern Matching

//Pattern matching in Swift 6 is more powerful and expressive, allowing for more concise and readable code. Enhancements include support for complex patterns and conditional matching in switch statements, as well as new pattern matching operators.  ￼

let statusCode = 404

switch statusCode {
case 200:
    print("OK")
case 400..<500:
    print("Client error") // Output: Client error
case 500..<600:
    print("Server error")
default:
    print("Unknown")
}

//6. Improved Interoperability

//Swift 6 enhances interoperability with other languages and platforms, including improved support for C++ and better integration with Objective-C. This facilitates the use of C++ libraries and data structures directly in Swift code and improves cross-platform application development.

//// C++ Code (MyMath.cpp)
//#include <iostream>
//
//extern "C" int addNumbers(int a, int b) {
//    return a + b;
//}
//
//// Swift Code
//import MyMath
//
//let result = addNumbers(3, 5)
//print(result) // Output: 8
