//
//  APIEndpoint.swift
//  trackly
//
//  Created by Aymen HECHMI on 1/9/2026.
//


nonisolated enum APIEndpoint {
    static let baseURL = "https://6a96db260e3240db9061744f.mockapi.io/api/v1"

    case orders

    var path: String {
        switch self {
        case .orders:
            "/orders"
        }
    }

    var url: String {
        Self.baseURL + path
    }
}
