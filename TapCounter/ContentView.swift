import SwiftUI

struct ContentView: View {
    @AppStorage("tapCount") private var count = 0
    @State private var showsResetConfirmation = false

    var body: some View {
        VStack(spacing: 0) {
            Button {
                if count < Int.max {
                    count += 1
                }
            } label: {
                VStack(spacing: 24) {
                    Text("Тап-счётчик")
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.7))

                    Text(count.formatted())
                        .font(.system(size: 88, weight: .bold, design: .rounded))
                        .monospacedDigit()
                        .minimumScaleFactor(0.2)
                        .lineLimit(1)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 24)
                        .accessibilityIdentifier("tapCount")

                    Text("Нажимайте на экран")
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.7))
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Увеличить счётчик")
            .accessibilityValue(String(count))
            .accessibilityHint("Каждое нажатие добавляет один")

            Button("Сбросить счётчик", role: .destructive) {
                showsResetConfirmation = true
            }
            .font(.body.weight(.medium))
            .tint(.white.opacity(0.8))
            .padding(20)
            .disabled(count == 0)
        }
        .background {
            LinearGradient(
                colors: [
                    Color(red: 0.09, green: 0.12, blue: 0.27),
                    Color(red: 0.18, green: 0.25, blue: 0.58)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
        }
        .preferredColorScheme(.dark)
        .confirmationDialog(
            "Обнулить счётчик?",
            isPresented: $showsResetConfirmation,
            titleVisibility: .visible
        ) {
            Button("Обнулить", role: .destructive) {
                count = 0
            }
            Button("Отмена", role: .cancel) {}
        }
    }
}
