//
//  OrderRepository.swift
//  trackly
//
//  Created by Aymen HECHMI on 31/8/2026.
//


protocol OrderRepository: Sendable {
    func fetchOrders() async throws -> [Order]
}