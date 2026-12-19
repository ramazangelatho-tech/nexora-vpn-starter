import SwiftUI

struct MoreView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink {
                    SettingsView()
                } label: {
                    Label("Настройки", systemImage: "gearshape.fill")
                }

                NavigationLink {
                    FeaturesView()
                } label: {
                    Label("Возможности", systemImage: "sparkles")
                }

                NavigationLink {
                    SupportView()
                } label: {
                    Label("Поддержка", systemImage: "headset")
                }
            }
            .navigationTitle("Ещё")
        }
        .preferredColorScheme(.dark)
    }
}
