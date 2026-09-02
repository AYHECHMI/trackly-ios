//
//  OrderAPIServiceProtocol.swift
//  trackly
//
//  Created by Aymen HECHMI on 1/9/2026.
//


import Alamofire

protocol OrderAPIServiceProtocol: Sendable {
    func fetchOrders() async throws -> [OrderDTO]
}

struct OrderAPIService: OrderAPIServiceProtocol {
    
    private let apiClient: any APIClientProtocol
    
    init(apiClient: any APIClientProtocol) {
        self.apiClient = apiClient
    }
    
    func fetchOrders() async throws -> [OrderDTO] {
        try await apiClient.request(
            .orders,
            as: [OrderDTO].self
        )
    }
}
