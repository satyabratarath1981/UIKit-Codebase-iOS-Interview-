import UIKit

// Basic Value Matching

let number = 3

switch number {
case 1:
    print("One")
case 2:
    print("Two")
case 3:
    print("Three")
default:
    print("Other")
}

// Range Matching

let age = 25

switch age {
case 0..<18:
    print("Minor")
case 18...:
    print("Adult")
case 65...:
    print("Senior")
default:
    print("Invalid Age")
}

// Tuple Matching

let coordinates = (2,3)
switch coordinates {
case (0, 0):
    print("Origin")
case (_, 0):
    print("On the x-axis")
case (0, _):
    print("On the y-axis")
case (-2...2, -2...2):
    print("With in small square")
default:
    print("Outside the square")
}

// Value binding

let point1 = (3, 4)
switch point1 {
case (let x, 0):
    print("On the x-axis at \(x)")
case (0, let y):
    print("On the x-axis at \(y)")
case (let x, let y):
    print("At (\(x), \(y))")
}

// Where clause

let point2 = (3, 4)
switch point2 {
case let (x, y) where x == y:
    print("Point lies on the line x == y")
case let (x, y) where x == -y:
    print("Point lies on the line x == -y")
case let (x, y):
    print("Point is at (\(x), \(y))")
}

// Enum Matching

enum Direction
{
    case north, south, east, west
    case custom(String)
}

let heading = Direction.custom("Northeast")
switch heading {
case .north:
    print("Heading North")
case .south:
    print("Heading South")
case .east:
    print("East")
case .custom(let name):
    print("Custom direction: \(name)")
default:
    print("Unknown Direction")
}

//Type matching with is

let value1: Any? = "Hello, Swift!"
switch value1 {
case is Int:
    print("It's an integer")
case is String:
    print("It's a string")
default:
    print("Unknown type")
}

// Complex patterns

let point3 = (2, 2)
switch point3 {
case (let x, let y) where x == y:
    print("On the diagonal")
case(let x, let y) where x > 0 && y > 0:
    print("In the first quadrant")
default:
    print("Other")
}

let value2 = 1
switch value2 {
case 1:
    print("One")
    fallthrough
case 2:
    print("Two")
default:
    print("Other")
}

// Handling Optionals

let name: String? = "Swift"
switch name {
case .some(let name):
    print("Name is \(name)!")
case .none:
    print("No name")
}

switch name{
case nil:
    print("No name")
case let value?:
    print("Name is \(value)!")
}

let numbers = [1, 2, 3, nil, 5]

for case let number? in numbers {
    print(number)
}
