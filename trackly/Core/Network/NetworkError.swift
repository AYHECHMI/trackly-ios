//
//  NetworkError.swift
//  trackly
//
//  Created by Aymen HECHMI on 1/9/2026.
//


import Foundation

nonisolated enum NetworkError: Error, Equatable {
    case noConnection
    case unauthorized
    case forbidden
    case notFound
    case serverError
    case decodingError
    case timeout
    case cancelled
    case unknown
}
