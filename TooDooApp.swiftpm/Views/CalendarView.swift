import SwiftUI
import SwiftData

struct CalendarView: View {
    @Query private var tasks: [TaskItem]
    @State private var currentDate = Date()
    
    private let calendar = Calendar.current
    private let daysInWeek = 7
    
    var body: some View {
        NavigationStack {
            VStack {
                // Header
                HStack {
                    Text(currentDate.formatted(.dateTime.month(.wide).year()))
                        .font(.title2.bold())
                    Spacer()
                    HStack(spacing: 16) {
                        Button(action: previousMonth) {
                            Image(systemName: "chevron.left")
                        }
                        Button(action: nextMonth) {
                            Image(systemName: "chevron.right")
                        }
                    }
                }
                .padding()
                
                // Days of week
                HStack {
                    ForEach(calendar.shortWeekdaySymbols, id: \.self) { day in
                        Text(day)
                            .font(.caption.bold())
                            .frame(maxWidth: .infinity)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.horizontal)
                
                // Calendar Grid
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: daysInWeek), spacing: 16) {
                    ForEach(daysInMonth(), id: \.self) { date in
                        if let date = date {
                            VStack(spacing: 4) {
                                Text("\(calendar.component(.day, from: date))")
                                    .font(.system(.body, design: .rounded))
                                    .fontWeight(calendar.isDateInToday(date) ? .bold : .regular)
                                    .foregroundColor(calendar.isDateInToday(date) ? .blue : .primary)
                                
                                // Dots for tasks
                                HStack(spacing: 2) {
                                    let dayTasks = tasksFor(date: date)
                                    ForEach(0..<min(dayTasks.count, 3), id: \.self) { index in
                                        Circle()
                                            .fill(colorFor(task: dayTasks[index]))
                                            .frame(width: 4, height: 4)
                                    }
                                }
                            }
                            .frame(height: 40)
                            .background(
                                Circle()
                                    .fill(Color.blue.opacity(calendar.isDateInToday(date) ? 0.1 : 0))
                            )
                        } else {
                            Text("")
                                .frame(height: 40)
                        }
                    }
                }
                .padding()
                
                Spacer()
                
                // Tasks for today/selected day
                List {
                    let todayTasks = tasksFor(date: Date())
                    if todayTasks.isEmpty {
                        Text("No tasks scheduled for today.")
                            .foregroundColor(.secondary)
                            .listRowBackground(Color.clear)
                    } else {
                        Section(header: Text("Today's Tasks")) {
                            ForEach(todayTasks) { task in
                                TaskRowView(task: task)
                            }
                        }
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Calendar")
            .background(Color.clear)
        }
    }
    
    private func tasksFor(date: Date) -> [TaskItem] {
        tasks.filter { task in
            if let reminder = task.reminderDate {
                return calendar.isDate(reminder, inSameDayAs: date)
            }
            // If no reminder, fallback to creation date
            return calendar.isDate(task.createdAt, inSameDayAs: date)
        }
    }
    
    private func colorFor(task: TaskItem) -> Color {
        switch task.priority {
        case .high: return .red
        case .medium: return .blue
        case .low: return .gray
        }
    }
    
    private func previousMonth() {
        if let newDate = calendar.date(byAdding: .month, value: -1, to: currentDate) {
            currentDate = newDate
        }
    }
    
    private func nextMonth() {
        if let newDate = calendar.date(byAdding: .month, value: 1, to: currentDate) {
            currentDate = newDate
        }
    }
    
    private func daysInMonth() -> [Date?] {
        guard let monthInterval = calendar.dateInterval(of: .month, for: currentDate),
              let monthFirstWeek = calendar.dateInterval(of: .weekOfMonth, for: monthInterval.start),
              let monthLastWeek = calendar.dateInterval(of: .weekOfMonth, for: monthInterval.end - 1) else {
            return []
        }
        
        var dates: [Date?] = []
        
        let firstDayIndex = calendar.component(.weekday, from: monthInterval.start) - calendar.firstWeekday
        let paddingDays = firstDayIndex >= 0 ? firstDayIndex : firstDayIndex + 7
        
        for _ in 0..<paddingDays {
            dates.append(nil)
        }
        
        var current = monthInterval.start
        while current < monthInterval.end {
            dates.append(current)
            current = calendar.date(byAdding: .day, value: 1, to: current)!
        }
        
        return dates
    }
}
