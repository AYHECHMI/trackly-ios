//
//  ControllableGetOrdersUseCase.swift
//  trackly
//
//  Created by Aymen HECHMI on 2/9/2026.
//


@testable import trackly

final class ControllableGetOrdersUseCase: GetOrdersUseCaseProtocol, @unchecked Sendable {

    private var continuation: CheckedContinuation<[Order], Error>?

    func execute() async throws -> [Order] {
        try await withCheckedThrowingContinuation { continuation in
            self.continuation = continuation
        }
    }

    func succeed(with orders: [Order]) {
        continuation?.resume(returning: orders)
        continuation = nil
    }

    func fail(with error: Error) {
        continuation?.resume(throwing: error)
        continuation = nil
    }
}