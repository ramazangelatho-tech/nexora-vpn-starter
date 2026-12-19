import SwiftUI

struct NotificationsView: View {
    private let notifications = [
        ("Добро пожаловать в Nexora", "Проект находится в демо-режиме."),
        ("Nexora iOS 2.0", "Подготовка интерфейса продолжается."),
        ("Статус проекта", "Реальное VPN-подключение пока не реализовано.")
    ]

    var body: some View {
        NavigationStack {
            List(notifications, id: \.0) { item in
                HStack(alignment: .top, spacing: 14) {
                    Image(systemName: "bell.badge.fill")
                        .foregroundStyle(.cyan)
                        .font(.title2)

                    VStack(alignment: .leading, spacing: 5) {
                        Text(item.0)
                            .font(.headline)

                        Text(item.1)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.vertical, 7)
            }
            .navigationTitle("Уведомления")
        }
        .preferredColorScheme(.dark)
    }
}
