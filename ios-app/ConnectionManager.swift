import Foundation
import SwiftUI

@MainActor
final class ConnectionManager: ObservableObject {
    @Published var isConnected = false
    @Published var status = "Не подключено"

    func toggleDemoConnection() {
        isConnected.toggle()

        if isConnected {
            status = "Демо активно"
        } else {
            status = "Не подключено"
        }
    }
}
