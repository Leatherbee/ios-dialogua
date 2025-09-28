//
//  NetworkMonitor.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 22/09/25.
//

import Network
import Combine

final class NetworkMonitor: ObservableObject {
    @MainActor static let shared = NetworkMonitor()
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue.global(qos: .background)
    
    @Published var isConnected: Bool = true

    init() {
        monitor.pathUpdateHandler = { path in
            DispatchQueue.main.async {
                self.isConnected = path.status == .satisfied
            }
        }
        monitor.start(queue: queue)
    }
}
