//
//  OrdersViewModel.swift
//  trackly
//
//  Created by Aymen HECHMI on 1/9/2026.
//


import Foundation
import Observation

@MainActor
@Observable
final class OrdersViewModel {

    enum State {
        case idle
        case loading
        case loaded([Order])
        case error(String)
    }

    private(set) var state: State = .idle

    private let getOrdersUseCase: any GetOrdersUseCaseProtocol

    init(getOrdersUseCase: any GetOrdersUseCaseProtocol) {
        self.getOrdersUseCase = getOrdersUseCase
    }

    func loadOrders() async {
        print("➡️ loadOrders() appelé")

        state = .loading

        do {
            let orders = try await getOrdersUseCase.execute()

            print("✅ \(orders.count) commandes reçues")

            state = .loaded(orders)
        } catch {
            print("❌ Erreur : \(error)")

            state = .error(
                "Impossible de charger les commandes."
            )
        }
    }
}
