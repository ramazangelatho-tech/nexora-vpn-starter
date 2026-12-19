import SwiftUI

struct SettingsView: View {
    @State private var notificationsEnabled = true
    @State private var autoConnectEnabled = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Основные") {
                    Toggle("Уведомления", isOn: $notificationsEnabled)
                    Toggle("Автоподключение", isOn: $autoConnectEnabled)
                }

                Section("О приложении") {
                    LabeledContent("Название", value: AppConfig.appName)
                    LabeledContent("Версия", value: AppConfig.version)
                    LabeledContent("Режим", value: "DEMO")
                }

                Section {
                    Text("Настройки пока демонстрационные. VPN-подключение не реализовано.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Настройки")
        }
        .preferredColorScheme(.dark)
    }
}
