//
//  OrderError.swift
//  trackly
//
//  Created by Aymen HECHMI on 1/9/2026.
//


enum OrderError: Error, Equatable {
    case offline
    case unauthorized
    case unavailable
    case invalidData
    case cancelled
    case unknown
}
