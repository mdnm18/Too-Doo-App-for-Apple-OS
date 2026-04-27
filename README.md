# 📝 Too-Doo App

## 🚀 Overview
Welcome to the **Too-Doo App** – a feature-packed, intuitive, and beautifully designed native **Task & Notes Manager** 🗂️✨. 

Built natively for Apple platforms using **Swift 5.9** and **SwiftUI**, Too-Doo delivers desktop-class performance, deep Apple ecosystem integrations, native haptics, biometric security, and robust local storage via **SwiftData**.

---

## 🏗️ Technical Architecture & Project Structure
The application is built inside a **Swift Playgrounds App (`.swiftpm`)** to allow seamless execution and live-previews across Mac and iPad.

### Core Technologies
- **UI Framework:** SwiftUI (iOS 17.0+ / macOS 14.0+)
- **Persistence Layer:** `SwiftData` (`TaskItem`, `SubtaskItem`, `NoteItem`)
- **Security:** `LocalAuthentication` (FaceID/TouchID)
- **Media & Assets:** `PhotosUI` (Image Attachments), `AVFoundation` (Audio placeholders)
- **Sensory & Background:** `CoreHaptics`, SwiftUI `Canvas` & `TimelineView` (Mandala Generator)
- **Contextual Systems:** `CoreLocation` (Geofencing), `UserNotifications` (Local Alerts)

### Directory Structure
📂 **`Models/`** - Defines the SwiftData schemas for tasks, subtasks, and notes.  
📂 **`Views/`** - Contains all UI components including the `TaskListView`, `CalendarView`, `PomodoroTimerView`, and `NotesGridView`.  
📂 **`Managers/`** - Singleton controllers managing Location, Notifications, Haptics, and Authentication.  
📜 **`MyApp.swift`** - The application entry point and `ModelContainer` configurator.  
📜 **`Package.swift`** - Defines capabilities like Location and FaceID usage strings.  

---

## 🎯 Current Features & Capabilities

### 🎨 **Live Mandala Background**
- A high-performance, generative breathing background using native SwiftUI `Canvas` and `TimelineView`.
- Adapts seamlessly to iOS Dark Mode and Light Mode.

### ✅ **Advanced Task Management**
- **Prioritization & Categorization:** Assign High/Medium/Low flags and Work/Personal tags.
- **Smart Reminders:** Trigger local notifications based on a specific Time or a physical Geofence boundary.
- **Visual Tags:** Beautiful, color-coded SwiftUI pill tags for easy scanning.

### 📅 **Instant Calendar View**
- A natively built SwiftUI Calendar grid.
- Displays colored priority dots beneath days that contain scheduled tasks.

### 🍅 **Pomodoro Focus Timer**
- A dedicated tab for deep work sessions.
- Features a massive, beautifully animated circular countdown ring.
- Variable time limits (15, 25, 50 mins) accompanied by robust Haptic feedback.

### 🗒️ **Rich Notes & Attachments**
- Capture thoughts, format text, and assign organizational colors.
- **Native Photo Picker:** Attach images directly from your iOS Photo Library, rendering them immediately within the note canvas.

### 🔒 **Biometric App Lock**
- Secure your tasks and notes via a dedicated Settings toggle.
- Utilizes Apple's `LocalAuthentication` to require **FaceID or TouchID** before unlocking the main dashboard.

---

## 🚀 Future Scope (Phase 5: Advanced System Integrations)

While the `.swiftpm` format provides incredible flexibility, our roadmap includes migrating back to a standard **Xcode Workspace (`.xcodeproj`)** to unlock Advanced Apple System Integrations (App Extensions). The planned features include:

1. **Home Screen & Lock Screen Widgets:** Quick view of today's tasks built via `WidgetKit`.
2. **Dynamic Island & Live Activities:** Track the active Pomodoro focus timer across the OS.
3. **Apple Watch App & Complications:** View and check off tasks directly from your wrist.
4. **CloudKit Sync:** Seamlessly sync tasks and notes across iPhone, iPad, and Mac via iCloud.
5. **Siri Shortcuts (App Intents):** Add tasks hands-free using "Hey Siri".
6. **Voice Memos:** Full `AVAudioRecorder` integration inside Note attachments.
7. **SharePlay/Collaboration:** Share and collaborate on a task list with another iOS user.

---

## 📥 Installation & Usage

### 💻 **Run Locally on Mac/Simulator**
1. Ensure you have **Xcode 15+** installed on your Mac.
2. Open the `TooDooApp.swiftpm` package by double-clicking it.
3. Select your desired simulator (e.g., iPhone 15 Pro).
4. Press **Cmd + R** to Build and Run!

---

## 🏆 Credits & Contact
Developed with ❤️ by **MD. NAYAJ MONDAL**  
📧 **Email**: [md.n.m.pius18@gmail.com](mailto:md.n.m.pius18@gmail.com)  
🔗 **LinkedIn**: [linkedin.com/in/md-nayaj-mondal](https://www.linkedin.com/in/md-nayaj-mondal)
