import SwiftUI
import UIKit

@main
struct MyFirstApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var score = 0
    @State private var power = 1
    @State private var isDark = true

    var body: some View {
        ZStack {
            (isDark ? Color.black : Color(UIColor.systemGroupedBackground))
                .ignoresSafeArea()

            VStack(spacing: 28) {
                HStack {
                    Text("GEEK OS v1.0")
                        .font(.caption)
                        .bold()
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.green.opacity(0.2))
                        .foregroundColor(.green)
                        .cornerRadius(8)

                    Spacer()

                    Button(action: { isDark.toggle() }) {
                        Image(systemName: isDark ? "sun.max.fill" : "moon.fill")
                            .font(.title2)
                            .foregroundColor(.orange)
                    }
                }
                .padding(.horizontal)

                Spacer()

                Text("Моё первое IPA")
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(isDark ? .white : .black)

                Text("\(score)")
                    .font(.system(size: 72, weight: .heavy, design: .rounded))
                    .foregroundColor(.blue)

                Text("Сила клика: +\(power)")
                    .font(.subheadline)
                    .foregroundColor(.gray)

                Button(action: {
                    score += power
                    let generator = UIImpactFeedbackGenerator(style: .medium)
                    generator.impactOccurred()
                }) {
                    Text("ТАПНУТЬ")
                        .font(.title2)
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 20)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(18)
                }
                .padding(.horizontal, 30)

                if score >= 25 {
                    Button(action: {
                        score -= 25
                        power += 1
                        let generator = UINotificationFeedbackGenerator()
                        generator.notificationOccurred(.success)
                    }) {
                        Text("Апгрейд +1 (цена: 25)")
                            .font(.headline)
                            .padding()
                            .background(Color.purple.opacity(0.85))
                            .foregroundColor(.white)
                            .cornerRadius(14)
                    }
                }

                Spacer()
            }
            .padding(.top)
        }
    }
}
