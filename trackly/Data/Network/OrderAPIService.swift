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

    func fetchOrders() async throws -> [OrderDTO] {
        try await AF
            .request(
                APIEndpoint.orders.url,
                method: .get
            )
            .validate()
            .serializingDecodable([OrderDTO].self)
            .value
    }
}
