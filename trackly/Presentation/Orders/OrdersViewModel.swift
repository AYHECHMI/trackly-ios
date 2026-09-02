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
        state = .loading

        do {
            let orders = try await getOrdersUseCase.execute()

            state = .loaded(orders)

        } catch let error as OrderError {

            state = .error(
                message(for: error)
            )

        } catch {

            state = .error(
                "Une erreur inattendue est survenue."
            )
        }
    }

    private func message(for error: OrderError) -> String {
        switch error {

        case .offline:
            "Aucune connexion Internet."

        case .unauthorized:
            "Votre session a expiré."

        case .unavailable:
            "Le service est temporairement indisponible."

        case .invalidData:
            "Impossible de lire les données reçues."

        case .cancelled:
            "Le chargement a été annulé."

        case .unknown:
            "Une erreur est survenue."
        }
    }
}
