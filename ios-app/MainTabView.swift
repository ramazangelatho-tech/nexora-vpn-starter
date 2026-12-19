import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Главная", systemImage: "house.fill")
                }

            LocationsView()
                .tabItem {
                    Label("Локации", systemImage: "globe")
                }

            SettingsView()
                .tabItem {
                    Label("Настройки", systemImage: "gearshape.fill")
                }
        }
        .tint(.cyan)
        .preferredColorScheme(.dark)
    }
}
