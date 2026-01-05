//
//  ViewController.swift
//  CoreDataSample
//
//  Created by Satyabrata Rath on 28/08/25.
//


//
//  ViewController.swift
//  CoreDataSample
//
//  Created by Satyabrata Rath on 28/08/25.
//

//🔹 What is Core Data?
//
//Core Data is Apple’s object graph and persistence framework.
//    •    It allows you to store, retrieve, update, and delete data in your iOS/macOS/watchOS/tvOS apps.
//    •    Think of it as a database manager but more than just a database—it also manages model layers, relationships, undo/redo, memory management, and more.
//
//⸻
//
//🔹 Why use Core Data?
//    •    Persistent storage → Saves data permanently (even after app restarts).
//    •    Relationships → Manages one-to-one, one-to-many, and many-to-many data relationships.
//    •    Efficient fetching → Uses queries, filtering, and sorting.
//    •    iCloud sync support → Works with CloudKit for syncing across devices.
//    •    Object-Oriented → You deal with Swift objects, not raw SQL.
//
//⸻
//
//🔹 Core Components
//    1.    NSManagedObjectModel → Schema of your data (like tables in a database).
//    2.    NSManagedObject → Represents a single record (row in a table).
//    3.    NSPersistentStoreCoordinator → Connects model with actual database (SQLite by default).
//    4.    NSManagedObjectContext (MOC) → Scratchpad for create, fetch, update, delete.
//    5.    NSPersistentContainer → Modern wrapper managing stack, gives easy access to context.

import UIKit
import CoreData

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    var tableView: UITableView!
    
    // 🔹 Array of managed objects (fetched Core Data entities)
    var tasks: [ToDoItemSample] = []
    
    // 🔹 Managed Object Context (MOC) from AppDelegate
    // Used to interact with Core Data (insert, fetch, update, delete)
    let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "To-Do List"
        view.backgroundColor = .systemBackground
        
        setupTableView()
        setupNavBar()
        
        // 🔹 Fetch records from Core Data
        fetchTasks()
        
        // 🔹 Insert a sample record if no tasks exist
        // Demonstrates how to create and save a new managed object
        if tasks.isEmpty {
            let sample = CoreDataSample.ToDoItemSample(context: context) // Creating a new managed object in context
            sample.title = "Sample Task"
            sample.isCompleted = false
            sample.createdAt = Date()
            saveContext() // Persist changes to underlying store (SQLite)
            fetchTasks()
        }
    }
    
    // MARK: - Setup UI
    func setupTableView() {
        tableView = UITableView()
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        view.addSubview(tableView)
        
        // Auto Layout (not Core Data specific)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leftAnchor.constraint(equalTo: view.leftAnchor),
            tableView.rightAnchor.constraint(equalTo: view.rightAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    func setupNavBar() {
        // 🔹 "+" button → Adds a new Core Data entity
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add,
                                                            target: self,
                                                            action: #selector(addTask))
    }
    
    // MARK: - Add Task
    @objc func addTask() {
        let alert = UIAlertController(title: "New Task",
                                      message: "Enter task title",
                                      preferredStyle: .alert)
        
        alert.addTextField()
        
        let saveAction = UIAlertAction(title: "Save", style: .default) { [unowned self] _ in
            guard let text = alert.textFields?.first?.text, !text.isEmpty else { return }
            
            // 🔹 Create a new NSManagedObject instance for the entity
            let newTask = ToDoItemSample(context: context)
            newTask.title = text
            newTask.isCompleted = false
            newTask.createdAt = Date()
            
            // 🔹 Save context to persist this object in the database
            saveContext()
            fetchTasks()
        }
        
        alert.addAction(saveAction)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        present(alert, animated: true)
    }
    
    // MARK: - TableView Datasource
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // 🔹 Number of managed objects currently fetched
        return tasks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let task = tasks[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        
        var content = cell.defaultContentConfiguration()
        content.text = task.title
        content.secondaryText = task.isCompleted ? "✅ Done" : "🕒 Pending"
        cell.contentConfiguration = content
        
        return cell
    }
    
    // MARK: - TableView Delegate
    // 🔹 Update managed object property and persist change
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tasks[indexPath.row].isCompleted.toggle()
        saveContext()
        fetchTasks()
    }
    
    // 🔹 Delete managed object from context and persist
    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            context.delete(tasks[indexPath.row]) // Mark for deletion
            saveContext() // Persist deletion to store
            fetchTasks()
        }
    }
    
    // MARK: - Core Data Helpers
    func fetchTasks() {
        // 🔹 NSFetchRequest = SQL-like query for Core Data entities
        let request: NSFetchRequest<ToDoItemSample> = ToDoItemSample.fetchRequest()
        
        // 🔹 SortDescriptor = ORDER BY createdAt DESC
        let sort = NSSortDescriptor(key: "createdAt", ascending: false)
        request.sortDescriptors = [sort]
        
        do {
            // 🔹 Fetch from persistent store → returns array of managed objects
            tasks = try context.fetch(request)
            tableView.reloadData()
        } catch {
            print("❌ Fetch failed: \(error)")
        }
    }
    
    func saveContext() {
        do {
            // 🔹 Commits changes from context → persistent store (SQLite database by default)
            try context.save()
        } catch {
            print("❌ Save error: \(error)")
        }
    }
}
