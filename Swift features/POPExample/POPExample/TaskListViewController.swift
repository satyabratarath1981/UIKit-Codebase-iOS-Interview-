//
//  TaskViewController.swift
//  POPExample
//
//  Created by Satyabrata Rath on 11/01/25.
//

import UIKit

class TaskListViewController: UITableViewController {
    
    private let taskManager: TaskManager  // Dependency injected
    
    // Inject TaskManager through initializer
    init(taskManager: TaskManager) {
        self.taskManager = taskManager
        super.init(style: .plain) // Call UITableViewController initializer
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Task Manager"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "TaskCell")
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addTask))
        
        // Sample tasks
        taskManager.addTask(ToDoTask(title: "Buy groceries", priority: .medium, dueDate: Date()))
        taskManager.addTask(ToDoTask(title: "Complete project", priority: .high, dueDate: Date().addingTimeInterval(86400)))
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return taskManager.tasks.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TaskCell", for: indexPath)
        let task = taskManager.tasks[indexPath.row]
        
        var content = UIListContentConfiguration.cell()
        content.text = task.title
        content.secondaryText = "Priority: \(task.priority.rawValue) | \(task.isCompleted ? "✅" : "❌")"
        cell.contentConfiguration = content
        
        return cell
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        taskManager.toggleTaskCompletion(at: indexPath.row)
        tableView.reloadRows(at: [indexPath], with: .automatic)
    }
    
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return true
    }
    
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            taskManager.removeTask(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
    
    @objc func addTask() {
        let newTask = ToDoTask(title: "New Task", priority: .low, dueDate: Date().addingTimeInterval(3600))
        taskManager.addTask(newTask)
        tableView.insertRows(at: [IndexPath(row: taskManager.tasks.count - 1, section: 0)], with: .automatic)
    }
}
