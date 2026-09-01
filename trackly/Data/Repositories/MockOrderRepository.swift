//
//  MockOrderRepository.swift
//  trackly
//
//  Created by Aymen HECHMI on 31/8/2026.
//


import Foundation

struct MockOrderRepository: OrderRepository {

    func fetchOrders() async throws -> [Order] {
        try await Task.sleep(for: .milliseconds(700))

        return [
            Order(
                id: "1",
                reference: "45821",
                status: .inTransit,
                expectedDeliveryDate: .now.addingTimeInterval(86_400),
                totalAmount: 42.90
            ),
            Order(
                id: "2",
                reference: "45817",
                status: .delivered,
                expectedDeliveryDate: nil,
                totalAmount: 89.50
            ),
            Order(
                id: "3",
                reference: "45789",
                status: .confirmed,
                expectedDeliveryDate: .now.addingTimeInterval(172_800),
                totalAmount: 27.99
            )
        ]
    }
}