import SwiftUI

struct ConfettiView: View {
    @State private var animate = false
    
    var body: some View {
        ZStack {
            ForEach(0..<50, id: \.self) { index in
                Circle()
                    .fill(Color.random)
                    .frame(width: 6, height: 6)
                    .scaleEffect(animate ? 0 : 1)
                    .opacity(animate ? 0 : 1)
                    .offset(
                        x: animate ? CGFloat.random(in: -300...300) : 0,
                        y: animate ? CGFloat.random(in: -400...400) : 0
                    )
                    .animation(
                        .easeOut(duration: 1.5)
                        .delay(Double.random(in: 0...0.3)),
                        value: animate
                    )
            }
        }
        .onAppear {
            animate = true
        }
    }
}

extension Color {
    static var random: Color {
        Color(
            red: .random(in: 0...1),
            green: .random(in: 0...1),
            blue: .random(in: 0...1)
        )
    }
}

struct CelebrationView: View {
    let onComplete: () -> Void
    let par: Int
    let score: Int
    @State private var messageScale: CGFloat = 0
    @State private var messageRotation: Double = 0
    
    private var celebrationMessage: String {
        if score == 1 {
            return "OMG HOLE IN ONE! 🏆"
        } else if score - par == -3 {
            return "Fabulous albatross! 🦅"
        } else if score - par == -2 {
            return "Awesome eagle! 🦅"
        } else if score - par == -1 {
            return "Nice birdie! 🐦"
        } else if score - par == 0 {
            return "Neat par! 👌"
        }
        return "Great shot!"
    }
    
    var body: some View {
        VStack {
            ZStack {
                ConfettiView()
                
                Text(celebrationMessage)
                    .font(.system(size: 36, weight: .heavy, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.yellow, .orange, .green],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .shadow(color: .black.opacity(0.3), radius: 4, x: 2, y: 2)
                    .scaleEffect(messageScale)
                    .rotationEffect(.degrees(messageRotation))
                    .animation(.interpolatingSpring(stiffness: 200, damping: 10), value: messageScale)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        .onAppear {
            // Animate message appearance
            withAnimation(.interpolatingSpring(stiffness: 200, damping: 10)) {
                messageScale = 1.2
            }
            
            // Add a wiggle effect
            withAnimation(.easeInOut(duration: 0.1).repeatCount(3, autoreverses: true).delay(0.3)) {
                messageRotation = 5
            }
            
            // Scale back to normal
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                withAnimation(.easeInOut(duration: 0.4)) {
                    messageScale = 1.0
                    messageRotation = 0
                }
            }
            
            // Auto-advance after celebration
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                onComplete()
            }
        }
    }
}

struct CelebrationView_Previews: PreviewProvider {
    static var previews: some View {
        CelebrationView(onComplete: {}, par: 4, score: 3)
    }
}
