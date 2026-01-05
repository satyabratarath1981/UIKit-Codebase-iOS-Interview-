//
//  TaskManager.swift
//  POPExample
//
//  Created by Satyabrata Rath on 11/01/25.
//

import UIKit

// MARK: - Base Protocol for a Task
protocol Task {
    var title: String { get set }
    var isCompleted: Bool { get set }
    
    mutating func toggleCompletion()
}

// Default implementation
extension Task {
    mutating func toggleCompletion() {
        isCompleted.toggle()
    }
}

// MARK: - Priority-Based Task Protocol
protocol Prioritizable {
    var priority: TaskPriority { get set }
}

// Enum for task priority
enum TaskPriority: String {
    case low = "Low"
    case medium = "Medium"
    case high = "High"
}

// MARK: - Task with Deadline
protocol Deadline {
    var dueDate: Date { get set }
}

// MARK: - Task Model Conforming to Multiple Protocols
struct ToDoTask: Task, Prioritizable, Deadline {
    var title: String
    var isCompleted: Bool = false
    var priority: TaskPriority
    var dueDate: Date
}

// MARK: - Task Manager
class TaskManager {
    private(set) var tasks: [ToDoTask] = []
    
    func addTask(_ task: ToDoTask) {
        tasks.append(task)
    }
    
    func removeTask(at index: Int) {
        guard tasks.indices.contains(index) else { return }
        tasks.remove(at: index)
    }
    
    func toggleTaskCompletion(at index: Int) {
        guard tasks.indices.contains(index) else { return }
        tasks[index].toggleCompletion()
    }
}
