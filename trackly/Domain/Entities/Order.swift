//
//  Order.swift
//  trackly
//
//  Created by Aymen HECHMI on 31/8/2026.
//


import Foundation

struct Order: Identifiable, Equatable, Sendable {
    let id: String
    let reference: String
    let status: Status
    let expectedDeliveryDate: Date?
    let totalAmount: Decimal

    enum Status: String, Sendable {
        case confirmed
        case shipped
        case inTransit
        case delivered
        case cancelled
    }
}

extension Order.Status {

    var title: String {
        switch self {
        case .confirmed:
            "Commande confirmée"

        case .shipped:
            "Commande expédiée"

        case .inTransit:
            "En cours de livraison"

        case .delivered:
            "Livrée"

        case .cancelled:
            "Annulée"
        }
    }
}
