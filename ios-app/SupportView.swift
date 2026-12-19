import SwiftUI

struct SupportView: View {
    @State private var message = ""
    @State private var showConfirmation = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "headset")
                    .font(.system(size: 65))
                    .foregroundStyle(.cyan)

                Text("Центр поддержки")
                    .font(.title2.bold())
                    .foregroundStyle(.white)

                Text("Опиши вопрос или проблему, и мы добавим обращение в демо-интерфейс.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)

                TextEditor(text: $message)
                    .frame(height: 150)
                    .scrollContentBackground(.hidden)
                    .padding(8)
                    .background(.white.opacity(0.07))
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                Button("Отправить демо-обращение") {
                    guard !message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
                        return
                    }
                    showConfirmation = true
                }
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(.blue.gradient)
                .clipShape(RoundedRectangle(cornerRadius: 16))

                Text("Демо: сообщение никуда не отправляется и не сохраняется.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
            .background(Color(red: 0.027, green: 0.043, blue: 0.086))
            .navigationTitle("Поддержка")
            .alert("Демо-обращение", isPresented: $showConfirmation) {
                Button("Понятно", role: .cancel) {
                    message = ""
                }
            } message: {
                Text("Это демонстрация интерфейса. Обращение не было отправлено.")
            }
        }
        .preferredColorScheme(.dark)
    }
}
