# ToDoApp - iOS UIKit + Core Data

A simple To-Do List iOS application built with UIKit (programmatic UI) and Core Data.

## Features
- Add tasks on the first screen
- View all tasks in a table on the second screen
- Swipe left on any row to **Edit** or **Delete** a task
- Edit presents a dialog allowing you to update the task name
- Data is persisted using **Core Data**

## Project Structure
```
ToDoApp/
├── AppDelegate.swift          # App lifecycle + Core Data stack
├── SceneDelegate.swift        # Scene lifecycle
├── CoreDataManager.swift      # Core Data CRUD operations
├── AddTaskViewController.swift  # Screen 1 - Add a task
├── TaskListViewController.swift # Screen 2 - View/Edit/Delete tasks
└── ToDoApp.xcdatamodeld/      # Core Data model (Task entity)
```

## How to Run
1. Open Xcode
2. Create a new iOS App project (UIKit, Storyboard, with Core Data)
3. Replace the generated files with these files
4. Build and Run on simulator or device

## Requirements
- iOS 14+
- Xcode 13+
- Swift 5
