import SwiftUI
import SwiftData

struct TaskListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \TaskItem.createdAt, order: .reverse) private var tasks: [TaskItem]
    @State private var searchText = ""
    @State private var showingAddTask = false
    
    var filteredTasks: [TaskItem] {
        if searchText.isEmpty {
            return tasks
        } else {
            return tasks.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    var activeTasks: [TaskItem] {
        filteredTasks.filter { !$0.isCompleted }
    }
    
    var completedTasks: [TaskItem] {
        filteredTasks.filter { $0.isCompleted }
    }
    
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Active Tasks (\(activeTasks.count))")) {
                    ForEach(activeTasks) { task in
                        TaskRowView(task: task)
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    deleteTask(task)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    }
                }
                
                if !completedTasks.isEmpty {
                    Section(header: Text("Completed Tasks (\(completedTasks.count))")) {
                        ForEach(completedTasks) { task in
                            TaskRowView(task: task)
                                .swipeActions(edge: .trailing) {
                                    Button(role: .destructive) {
                                        deleteTask(task)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .navigationTitle("Tasks")
            .searchable(text: $searchText, prompt: "Search tasks...")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddTask = true }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showingAddTask) {
                AddTaskView()
            }
        }
    }
    
    private func deleteTask(_ task: TaskItem) {
        modelContext.delete(task)
        HapticManager.shared.impact(style: .rigid)
    }
}

struct AddTaskView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var title = ""
    @State private var hasReminder = false
    @State private var reminderDate = Date()
    @State private var hasLocation = false
    @State private var priority: TaskPriority = .medium
    @State private var category: TaskCategory = .none
    @State private var recurrence: RecurrenceRule = .none
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Task Details")) {
                    TextField("What do you need to do?", text: $title)
                }
                
                Section(header: Text("Organization")) {
                    Picker("Priority", selection: $priority) {
                        ForEach(TaskPriority.allCases, id: \.self) { p in
                            Text(p.rawValue).tag(p)
                        }
                    }
                    Picker("Category", selection: $category) {
                        ForEach(TaskCategory.allCases, id: \.self) { c in
                            Text(c.rawValue).tag(c)
                        }
                    }
                    Picker("Repeat", selection: $recurrence) {
                        ForEach(RecurrenceRule.allCases, id: \.self) { r in
                            Text(r.rawValue).tag(r)
                        }
                    }
                }
                
                Section(header: Text("Smart Reminders")) {
                    Toggle("Time Reminder", isOn: $hasReminder)
                    if hasReminder {
                        DatePicker("Date & Time", selection: $reminderDate)
                    }
                    
                    Toggle("Location Reminder", isOn: $hasLocation)
                    if hasLocation {
                        Text("Current location will be used")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { saveTask() }
                        .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
    
    private func saveTask() {
        let newTask = TaskItem(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            reminderDate: hasReminder ? reminderDate : nil,
            hasLocationReminder: hasLocation,
            latitude: hasLocation ? 37.7749 : nil, // Placeholder for actual location
            longitude: hasLocation ? -122.4194 : nil,
            priority: priority,
            category: category,
            recurrenceRule: recurrence
        )
        
        modelContext.insert(newTask)
        
        if hasReminder {
            NotificationManager.shared.scheduleReminder(for: newTask)
        }
        
        if hasLocation {
            LocationManager.shared.startMonitoring(for: newTask)
        }
        
        HapticManager.shared.success()
        dismiss()
    }
}
