import CoreData
import UIKit

class CoreDataManager {

    static let shared = CoreDataManager()

    var context: NSManagedObjectContext {
        return (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    }

    // Fetch all tasks
    func fetchTasks() -> [Task] {
        let request: NSFetchRequest<Task> = Task.fetchRequest()
        do {
            return try context.fetch(request)
        } catch {
            print("Failed to fetch tasks: \(error)")
            return []
        }
    }

    // Save a new task
    func saveTask(name: String) {
        let task = Task(context: context)
        task.name = name
        saveContext()
    }

    // Delete a task
    func deleteTask(_ task: Task) {
        context.delete(task)
        saveContext()
    }

    // Update a task
    func updateTask(_ task: Task, newName: String) {
        task.name = newName
        saveContext()
    }

    // Save context
    private func saveContext() {
        do {
            try context.save()
        } catch {
            print("Failed to save context: \(error)")
        }
    }
}
