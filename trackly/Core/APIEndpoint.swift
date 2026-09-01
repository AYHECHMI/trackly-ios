//
//  APIEndpoint.swift
//  trackly
//
//  Created by Aymen HECHMI on 1/9/2026.
//


nonisolated enum APIEndpoint {
    static let baseURL = "https://api.example.com"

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
