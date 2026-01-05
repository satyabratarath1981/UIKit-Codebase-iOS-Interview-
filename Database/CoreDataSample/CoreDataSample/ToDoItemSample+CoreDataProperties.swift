//
//  ToDoItemSample+CoreDataProperties.swift
//  CoreDataSample
//
//  Created by Satyabrata Rath on 28/08/25.
//
//

import Foundation
import CoreData


extension ToDoItemSample {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ToDoItemSample> {
        return NSFetchRequest<ToDoItemSample>(entityName: "ToDoItemSample")
    }

    @NSManaged public var title: String?
    @NSManaged public var isCompleted: Bool
    @NSManaged public var createdAt: Date?

}

extension ToDoItemSample : Identifiable {

}
