//
//  RemoteOrderRepository.swift
//  trackly
//
//  Created by Aymen HECHMI on 1/9/2026.
//


struct RemoteOrderRepository: OrderRepository {

    private let apiService: any OrderAPIServiceProtocol

    init(apiService: any OrderAPIServiceProtocol) {
        self.apiService = apiService
    }

    func fetchOrders() async throws -> [Order] {
        let dtoList = try await apiService.fetchOrders()

        return dtoList.map {
            $0.toDomain()
        }
    }
}
