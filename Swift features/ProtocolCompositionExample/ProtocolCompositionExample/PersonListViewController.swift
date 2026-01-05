//
//  PersonListViewController.swift
//  ProtocolCompositionExample
//
//  Created by Satyabrata Rath on 11/01/25.
//

import UIKit

//How Protocol Composition Works Here
//    1.    IdentifiableEntity combines Nameable and Ageable, enforcing that any conforming type has name and age.
//    2.    Person conforms to IdentifiableEntity, meaning it automatically has both name and age.
//    3.    PersonListViewController stores an array of IdentifiableEntity, allowing flexibility (you could add other types in the future).
//    4.    PersonDetailViewController takes any IdentifiableEntity, making it reusable for other entity types beyond Person.
                                                                                            
class PersonListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    private let tableView = UITableView()
    private var people: [IdentifiableEntity] = [
        Person(name: "Alice", age: 25),
        Person(name: "Bob", age: 30),
        Person(name: "Charlie", age: 22)
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "People"
        view.backgroundColor = .white
        
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        
        view.addSubview(tableView)
        tableView.frame = view.bounds
    }

    // MARK: - TableView DataSource
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return people.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let person = people[indexPath.row]
        cell.textLabel?.text = "\(person.name) - \(person.age) years"
        return cell
    }

    // MARK: - TableView Delegate
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedPerson = people[indexPath.row]
        let detailVC = PersonDetailViewController(person: selectedPerson)
        navigationController?.pushViewController(detailVC, animated: true)
    }
}
