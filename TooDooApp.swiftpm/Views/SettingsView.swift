import SwiftUI

struct SettingsView: View {
    @AppStorage("isAppLocked") private var isAppLocked = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Security")) {
                    Toggle("Require FaceID / TouchID", isOn: $isAppLocked)
                }
                
                Section(header: Text("About")) {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                    HStack {
                        Text("Developer")
                        Spacer()
                        Text("MD NAYAJ MONDAL")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}
