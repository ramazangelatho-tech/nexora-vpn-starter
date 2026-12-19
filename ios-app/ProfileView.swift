import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 22) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 85))
                    .foregroundStyle(.cyan)

                Text("Гость Nexora")
                    .font(.title2.bold())
                    .foregroundStyle(.white)

                Text("DEMO ACCOUNT")
                    .font(.caption.weight(.bold))
                    .tracking(2)
                    .foregroundStyle(.cyan)

                VStack(spacing: 14) {
                    profileRow("Статус аккаунта", "Демо")
                    profileRow("Подписка", "Не оформлена")
                    profileRow("Версия приложения", AppConfig.version)
                }
                .padding()
                .background(.white.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 18))

                Text("Это демонстрационный профиль. Регистрация и авторизация пока не реализованы.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(red: 0.027, green: 0.043, blue: 0.086))
            .navigationTitle("Профиль")
        }
        .preferredColorScheme(.dark)
    }

    private func profileRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(.white)

            Spacer()

            Text(value)
                .foregroundStyle(.cyan)
        }
    }
}
