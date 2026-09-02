//
//  OrderDTO.swift
//  trackly
//
//  Created by Aymen HECHMI on 1/9/2026.
//


import Foundation

import Foundation

nonisolated struct OrderDTO: Decodable, Sendable {
    let id: String
    let reference: String
    let status: String
    let expectedDeliveryDate: Date?
    let totalAmount: Decimal
}

extension OrderDTO {

    func toDomain() -> Order {
        Order(
            id: id,
            reference: reference,
            status: Order.Status(rawValue: status) ?? .confirmed,
            expectedDeliveryDate: expectedDeliveryDate,
            totalAmount: totalAmount
        )
    }
}
