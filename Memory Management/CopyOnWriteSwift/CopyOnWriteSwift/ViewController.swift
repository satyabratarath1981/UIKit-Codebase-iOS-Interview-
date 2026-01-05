//
//  ViewController.swift
//  CopyOnWriteSwift
//
//  Created by Satyabrata Rath on 26/02/25.
//

import UIKit

// MARK: - Person Model with Copy-on-Write Optimization
struct Person {
    var name: String
    var age: Int
}

// MARK: - Wrapper Class for CoW
final class PeopleStorage {
    var people: [Person]
    
    init(_ people: [Person]) {
        self.people = people
    }
    
    func copyIfNeeded(_ storage: inout PeopleStorage) {
        if !isKnownUniquelyReferenced(&storage) {
            print("Copying storage to maintain uniqueness")
            storage = PeopleStorage(storage.people)
        }
    }
}

// MARK: - Custom Struct Implementing CoW
struct People {
    private var storage: PeopleStorage
    
    init(_ people: [Person]) {
        self.storage = PeopleStorage(people)
    }
    
    var people: [Person] {
        get { storage.people }
        set {
            storage.copyIfNeeded(&storage) // Ensure unique reference before mutation
            print("Modifying people array")
            storage.people = newValue
        }
    }
}

// MARK: - ViewController
class CopyOnWriteViewController: UIViewController {
    private var people = People([Person(name: "Alice", age: 25), Person(name: "Bob", age: 30)])
    private let tableView = UITableView()
    private let addButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Copy-on-Write Demo"
        view.backgroundColor = .white
        setupTableView()
        setupAddButton()
    }
    
    private func setupTableView() {
        tableView.frame = view.bounds
        tableView.dataSource = self
        view.addSubview(tableView)
    }
    
    private func setupAddButton() {
        addButton.setTitle("Add Person", for: .normal)
        addButton.addTarget(self, action: #selector(addPerson), for: .touchUpInside)
        addButton.frame = CGRect(x: 20, y: view.bounds.height - 60, width: view.bounds.width - 40, height: 40)
        addButton.backgroundColor = .systemBlue
        addButton.setTitleColor(.white, for: .normal)
        addButton.layer.cornerRadius = 8
        view.addSubview(addButton)
    }
    
    @objc private func addPerson() {
        print("Adding new person")
        people.people.append(Person(name: "New Person", age: Int.random(in: 20...40)))
        tableView.reloadData()
    }
}

// MARK: - UITableViewDataSource
extension CopyOnWriteViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return people.people.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        let person = people.people[indexPath.row]
        cell.textLabel?.text = person.name
        cell.detailTextLabel?.text = "Age: \(person.age)"
        return cell
    }
}
