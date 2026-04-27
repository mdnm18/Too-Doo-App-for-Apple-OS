import SwiftUI

struct TaskRowView: View {
    @Bindable var task: TaskItem
    
    var body: some View {
        HStack {
            Button(action: toggleCompletion) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundColor(task.isCompleted ? .green : .gray)
            }
            .buttonStyle(PlainButtonStyle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .strikethrough(task.isCompleted)
                    .foregroundColor(task.isCompleted ? .secondary : .primary)
                    .font(.headline)
                
                HStack {
                    if let reminder = task.reminderDate {
                        Label(reminder.formatted(date: .abbreviated, time: .shortened), systemImage: "bell.fill")
                            .font(.caption)
                            .foregroundColor(.blue)
                    }
                    
                    if task.hasLocationReminder {
                        Label("Location", systemImage: "location.fill")
                            .font(.caption)
                            .foregroundColor(.purple)
                    }
                }
                
                HStack(spacing: 6) {
                    if task.priority != .medium {
                        Text(task.priority.rawValue)
                            .font(.caption2.bold())
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(task.priority == .high ? Color.red.opacity(0.2) : Color.blue.opacity(0.2))
                            .foregroundColor(task.priority == .high ? .red : .blue)
                            .clipShape(Capsule())
                    }
                    
                    if task.category != .none {
                        Text(task.category.rawValue)
                            .font(.caption2.bold())
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.secondary.opacity(0.2))
                            .clipShape(Capsule())
                    }
                    
                    if task.recurrenceRule != .none {
                        Image(systemName: "repeat")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }
            }
            
            Spacer()
        }
        .padding(.vertical, 8)
        .contentShape(Rectangle())
    }
    
    private func toggleCompletion() {
        withAnimation {
            task.isCompleted.toggle()
        }
        HapticManager.shared.impact(style: .light)
        if task.isCompleted {
            HapticManager.shared.success()
        }
    }
}
