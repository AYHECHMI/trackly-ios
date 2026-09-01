//
//  GetOrdersUseCaseProtocol.swift
//  trackly
//
//  Created by Aymen HECHMI on 31/8/2026.
//


protocol GetOrdersUseCaseProtocol: Sendable {
    func execute() async throws -> [Order]
}

struct GetOrdersUseCase: GetOrdersUseCaseProtocol {

    private let repository: any OrderRepository

    init(repository: any OrderRepository) {
        self.repository = repository
    }

    func execute() async throws -> [Order] {
        try await repository.fetchOrders()
    }
}
