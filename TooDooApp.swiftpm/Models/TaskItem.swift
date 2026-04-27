import Foundation
import SwiftData

enum TaskPriority: String, Codable, CaseIterable {
    case low = "Low"
    case medium = "Medium"
    case high = "High"
}

enum TaskCategory: String, Codable, CaseIterable {
    case none = "None"
    case work = "Work"
    case personal = "Personal"
    case urgent = "Urgent"
}

enum RecurrenceRule: String, Codable, CaseIterable {
    case none = "None"
    case daily = "Daily"
    case weekly = "Weekly"
    case monthly = "Monthly"
}

@Model
final class TaskItem {
    var id: UUID
    var title: String
    var isCompleted: Bool
    var createdAt: Date
    var reminderDate: Date?
    var hasLocationReminder: Bool
    var latitude: Double?
    var longitude: Double?
    
    var priority: TaskPriority
    var category: TaskCategory
    var recurrenceRule: RecurrenceRule
    
    @Relationship(deleteRule: .cascade, inverse: \SubtaskItem.parentTask)
    var subtasks: [SubtaskItem]
    
    init(title: String, 
         isCompleted: Bool = false, 
         reminderDate: Date? = nil, 
         hasLocationReminder: Bool = false, 
         latitude: Double? = nil, 
         longitude: Double? = nil,
         priority: TaskPriority = .medium,
         category: TaskCategory = .none,
         recurrenceRule: RecurrenceRule = .none) {
        
        self.id = UUID()
        self.title = title
        self.isCompleted = isCompleted
        self.createdAt = Date()
        self.reminderDate = reminderDate
        self.hasLocationReminder = hasLocationReminder
        self.latitude = latitude
        self.longitude = longitude
        self.priority = priority
        self.category = category
        self.recurrenceRule = recurrenceRule
        self.subtasks = []
    }
}
