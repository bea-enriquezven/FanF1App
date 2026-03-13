//
//  DriversViewModel.swift
//  FanF1App
//
//  Created by Beatriz Enríquez on 24/02/26.
//

import Foundation
import Combine

import Foundation

@MainActor
final class DriversViewModel: ObservableObject {
    @Published private(set) var drivers: [Drivers] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let controller: F1Controller

    init(controller: F1Controller) {
        self.controller = controller
    }

    func loadDrivers() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let result = try await controller.fetchDrivers()
            // Si luego quieres ordenar, hazlo aquí (sin romper compilación):
            self.drivers = result
            print(self.drivers)
        } catch {
            self.errorMessage = String(describing: error)
            print("El errors es: \(errorMessage ?? "NO HAY ERROR")")
            self.drivers = []
        }
    }
}

