//
//  POPExampleTests.swift
//  POPExampleTests
//
//  Created by Satyabrata Rath on 11/01/25.
//

import XCTest
@testable import POPExample
final class POPExampleTests: XCTestCase {
    
    var taskManager: TaskManager!
    
    override func setUpWithError() throws {
        taskManager = TaskManager()
    }
    
    override func tearDownWithError() throws {
        taskManager = nil
    }
    
    func testAddTask() {
        let task = ToDoTask(title: "Test Task", priority: .high, dueDate: Date())
        taskManager.addTask(task)
        XCTAssertEqual(taskManager.tasks.count, 1, "Task should be added")
        XCTAssertEqual(taskManager.tasks.first?.title, "Test Task", "Task title should match")
    }
    
    func testRemoveTask() {
        let task = ToDoTask(title: "Delete Me", priority: .medium, dueDate: Date())
        taskManager.addTask(task)
        
        taskManager.removeTask(at: 0)
        
        XCTAssertEqual(taskManager.tasks.count, 0, "Task should be removed")
    }
    
    func testToggleTaskCompletion() {
           var task = ToDoTask(title: "Complete Task", priority: .low, dueDate: Date())
           taskManager.addTask(task)

           taskManager.toggleTaskCompletion(at: 0)

           XCTAssertTrue(taskManager.tasks[0].isCompleted, "Task should be marked as completed")
       }

       func testToggleTaskCompletionTwice() {
           var task = ToDoTask(title: "Uncheck Task", priority: .low, dueDate: Date())
           taskManager.addTask(task)

           taskManager.toggleTaskCompletion(at: 0)
           taskManager.toggleTaskCompletion(at: 0)

           XCTAssertFalse(taskManager.tasks[0].isCompleted, "Task should be unmarked when toggled twice")
       }
    
}
