import SwiftUI
import LocalAuthentication

struct ContentView: View {
    @AppStorage("isAppLocked") private var isAppLocked = false
    @State private var isUnlocked = false
    
    var body: some View {
        Group {
            if isAppLocked && !isUnlocked {
                LockedAppView(isUnlocked: $isUnlocked)
            } else {
                MainTabView()
            }
        }
    }
}

struct MainTabView: View {
    var body: some View {
        ZStack {
            // Live Breathing Background
            MandalaBackgroundView()
            
            TabView {
                TaskListView()
                    .tabItem {
                        Label("Tasks", systemImage: "checklist")
                    }
                
                CalendarView()
                    .tabItem {
                        Label("Calendar", systemImage: "calendar")
                    }
                
                PomodoroTimerView()
                    .tabItem {
                        Label("Focus", systemImage: "timer")
                    }
                
                NotesGridView()
                    .tabItem {
                        Label("Notes", systemImage: "note.text")
                    }
                
                SettingsView()
                    .tabItem {
                        Label("Settings", systemImage: "gearshape")
                    }
            }
            .onAppear {
                #if os(iOS)
                let tabBarAppearance = UITabBarAppearance()
                tabBarAppearance.configureWithDefaultBackground()
                UITabBar.appearance().scrollEdgeAppearance = tabBarAppearance
                #endif
            }
        }
        .onAppear {
            LocationManager.shared.requestAuthorization()
            NotificationManager.shared.requestAuthorization()
        }
    }
}

struct LockedAppView: View {
    @Binding var isUnlocked: Bool
    
    var body: some View {
        ZStack {
            MandalaBackgroundView()
            
            VStack(spacing: 20) {
                Image(systemName: "lock.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.white)
                
                Text("TooDoo is Locked")
                    .font(.title.bold())
                    .foregroundColor(.white)
                
                Button("Unlock with FaceID / TouchID") {
                    authenticate()
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
            }
        }
        .onAppear {
            authenticate()
        }
    }
    
    private func authenticate() {
        AuthenticationManager.shared.authenticate { success in
            if success {
                withAnimation {
                    isUnlocked = true
                }
            }
        }
    }
}
