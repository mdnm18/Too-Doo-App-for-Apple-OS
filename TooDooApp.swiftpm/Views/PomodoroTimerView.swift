import SwiftUI

struct PomodoroTimerView: View {
    @State private var timeRemaining = 25 * 60
    @State private var isActive = false
    @State private var selectedMinutes = 25
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var timeString: String {
        let minutes = timeRemaining / 60
        let seconds = timeRemaining % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    var progress: Double {
        let total = Double(selectedMinutes * 60)
        return 1.0 - (Double(timeRemaining) / total)
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 40) {
                Text("Focus Timer")
                    .font(.largeTitle.bold())
                
                ZStack {
                    Circle()
                        .stroke(lineWidth: 20)
                        .opacity(0.3)
                        .foregroundColor(.blue)
                    
                    Circle()
                        .trim(from: 0.0, to: CGFloat(min(progress, 1.0)))
                        .stroke(style: StrokeStyle(lineWidth: 20, lineCap: .round, lineJoin: .round))
                        .foregroundColor(.blue)
                        .rotationEffect(Angle(degrees: 270.0))
                        .animation(.linear, value: progress)
                    
                    Text(timeString)
                        .font(.system(size: 60, weight: .bold, design: .rounded))
                        .monospacedDigit()
                        .contentTransition(.numericText())
                }
                .frame(width: 250, height: 250)
                .padding()
                
                if !isActive && timeRemaining == selectedMinutes * 60 {
                    HStack {
                        Text("Session:")
                        Picker("Minutes", selection: $selectedMinutes) {
                            Text("15 min").tag(15)
                            Text("25 min").tag(25)
                            Text("50 min").tag(50)
                        }
                        .pickerStyle(.menu)
                        .onChange(of: selectedMinutes) { newValue in
                            timeRemaining = newValue * 60
                        }
                    }
                }
                
                HStack(spacing: 30) {
                    Button(action: {
                        isActive.toggle()
                        HapticManager.shared.impact(style: .medium)
                    }) {
                        Image(systemName: isActive ? "pause.fill" : "play.fill")
                            .font(.system(size: 30))
                            .foregroundColor(.white)
                            .frame(width: 80, height: 80)
                            .background(isActive ? Color.orange : Color.green)
                            .clipShape(Circle())
                            .shadow(radius: 5)
                    }
                    
                    Button(action: {
                        isActive = false
                        timeRemaining = selectedMinutes * 60
                        HapticManager.shared.impact(style: .rigid)
                    }) {
                        Image(systemName: "arrow.clockwise")
                            .font(.system(size: 30))
                            .foregroundColor(.primary)
                            .frame(width: 80, height: 80)
                            .background(Color.secondary.opacity(0.2))
                            .clipShape(Circle())
                    }
                }
                
                Spacer()
            }
            .padding(.top, 40)
            .navigationBarHidden(true)
            .background(Color.clear)
        }
        .onReceive(timer) { _ in
            guard isActive else { return }
            
            if timeRemaining > 0 {
                timeRemaining -= 1
            } else {
                isActive = false
                HapticManager.shared.success()
                // Could trigger a local notification here
            }
        }
    }
}
