import SwiftUI

struct MandalaBackgroundView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        TimelineView(.animation) { timeline in
            Canvas { context, size in
                let now = timeline.date.timeIntervalSinceReferenceDate
                let center = CGPoint(x: size.width / 2, y: size.height / 2)
                let baseRadius = min(size.width, size.height) * 0.4
                
                // Colors based on theme
                let baseColor = colorScheme == .dark ? Color.blue.opacity(0.3) : Color.purple.opacity(0.3)
                let accentColor = colorScheme == .dark ? Color.cyan.opacity(0.5) : Color.pink.opacity(0.5)
                
                // Draw Mandala Layers
                for i in 0..<8 {
                    let angleOffset = (now * 0.2) + Double(i) * (.pi / 4)
                    let radiusOffset = sin(now + Double(i)) * 20
                    let radius = baseRadius + radiusOffset - Double(i * 15)
                    
                    if radius > 0 {
                        var path = Path()
                        for j in 0..<12 {
                            let angle = angleOffset + Double(j) * (.pi / 6)
                            let x = center.x + CGFloat(cos(angle) * radius)
                            let y = center.y + CGFloat(sin(angle) * radius)
                            
                            if j == 0 {
                                path.move(to: CGPoint(x: x, y: y))
                            } else {
                                // Add petals
                                let control1 = CGPoint(x: center.x + CGFloat(cos(angle - 0.1) * (radius * 1.2)),
                                                       y: center.y + CGFloat(sin(angle - 0.1) * (radius * 1.2)))
                                let control2 = CGPoint(x: center.x + CGFloat(cos(angle + 0.1) * (radius * 1.2)),
                                                       y: center.y + CGFloat(sin(angle + 0.1) * (radius * 1.2)))
                                path.addCurve(to: CGPoint(x: x, y: y), control1: control1, control2: control2)
                            }
                        }
                        path.closeSubpath()
                        
                        let color = i % 2 == 0 ? baseColor : accentColor
                        context.stroke(path, with: .color(color), lineWidth: 2)
                        context.fill(path, with: .color(color.opacity(0.1)))
                    }
                }
            }
            .ignoresSafeArea()
        }
        .background(colorScheme == .dark ? Color.black : Color.white)
    }
}
