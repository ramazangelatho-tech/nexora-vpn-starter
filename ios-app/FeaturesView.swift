import SwiftUI

struct FeaturesView: View {
    private let features = [
        ("lock.shield.fill", "Защита данных", "Концепция будущей защиты соединения"),
        ("globe", "Глобальные локации", "Демонстрационный список стран"),
        ("bolt.fill", "Быстрый интерфейс", "Простой и удобный доступ"),
        ("moon.stars.fill", "Dark Premium", "Тёмный дизайн Nexora")
    ]

    var body: some View {
        NavigationStack {
            List(features, id: \.1) { feature in
                HStack(spacing: 16) {
                    Image(systemName: feature.0)
                        .font(.title2)
                        .foregroundStyle(.cyan)
                        .frame(width: 35)

                    VStack(alignment: .leading, spacing: 5) {
                        Text(feature.1)
                            .font(.headline)

                        Text(feature.2)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.vertical, 7)
            }
            .navigationTitle("Возможности")
        }
        .preferredColorScheme(.dark)
    }
}
