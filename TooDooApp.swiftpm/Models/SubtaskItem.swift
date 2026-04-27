import Foundation
import SwiftData

@Model
final class SubtaskItem {
    var id: UUID
    var title: String
    var isCompleted: Bool
    
    var parentTask: TaskItem?
    
    init(title: String, isCompleted: Bool = false) {
        self.id = UUID()
        self.title = title
        self.isCompleted = isCompleted
    }
}
