//
//  MockGetOrdersUseCase.swift
//  trackly
//
//  Created by Aymen HECHMI on 2/9/2026.
//


@testable import trackly

struct MockGetOrdersUseCase: GetOrdersUseCaseProtocol {

    let result: Result<[Order], Error>

    func execute() async throws -> [Order] {
        try result.get()
    }
}