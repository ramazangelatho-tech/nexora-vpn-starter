import SwiftUI

struct DashboardView: View {
    @StateObject private var connection = ConnectionManager()

    var body: some View {
        ZStack {
            Color(red: 0.027, green: 0.043, blue: 0.086)
                .ignoresSafeArea()

            VStack(spacing: 28) {
                Text("NEXORA")
                    .font(.system(size: 30, weight: .bold))
                    .tracking(6)
                    .foregroundStyle(.white)

                Image(systemName: "shield.lefthalf.filled")
                    .font(.system(size: 76))
                    .foregroundStyle(.cyan)

                Text(connection.status)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(.white)

                Button {
                    connection.toggleDemoConnection()
                } label: {
                    Text(connection.isConnected
                         ? "Отключить демо"
                         : "Подключить демо")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [.blue, .cyan],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                }
                .padding(.horizontal, 28)

                Text("DEMO MODE • VPN NOT IMPLEMENTED")
                    .font(.system(size: 10, weight: .medium))
                    .tracking(1)
                    .foregroundStyle(.gray)
            }
        }
        .preferredColorScheme(.dark)
    }
}
