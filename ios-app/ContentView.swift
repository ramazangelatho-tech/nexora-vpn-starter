
import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            Color(red: 0.027, green: 0.043, blue: 0.086)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                Text("N")
                    .font(.system(size: 76, weight: .black))
                    .foregroundStyle(.white)
                    .frame(width: 120, height: 120)
                    .background(
                        LinearGradient(
                            colors: [.blue, .cyan],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 32))

                Text("NEXORA")
                    .font(.system(size: 32, weight: .bold))
                    .tracking(7)
                    .foregroundStyle(.white)

                Text("YOUR DIGITAL FREEDOM")
                    .font(.system(size: 11, weight: .medium))
                    .tracking(3)
                    .foregroundStyle(.cyan)

                Spacer()

                Text("iOS 2.0 • PROJECT PREVIEW")
                    .font(.system(size: 10))
                    .foregroundStyle(.gray)
                    .padding(.bottom, 30)
            }
        }
        .preferredColorScheme(.dark)
    }
}
