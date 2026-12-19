import SwiftUI

struct LocationsView: View {
    private let locations = [
        ("🇳🇱", "Нидерланды", "Amsterdam"),
        ("🇩🇪", "Германия", "Frankfurt"),
        ("🇫🇷", "Франция", "Paris"),
        ("🇬🇧", "Великобритания", "London"),
        ("🇺🇸", "США", "New York"),
        ("🇯🇵", "Япония", "Tokyo")
    ]

    var body: some View {
        NavigationStack {
            List(locations, id: \.2) { location in
                HStack(spacing: 14) {
                    Text(location.0)
                        .font(.largeTitle)

                    VStack(alignment: .leading, spacing: 4) {
                        Text(location.1)
                            .font(.headline)

                        Text(location.2)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Text("DEMO")
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(.cyan)
                }
                .padding(.vertical, 6)
            }
            .navigationTitle("Локации")
        }
        .preferredColorScheme(.dark)
    }
}
