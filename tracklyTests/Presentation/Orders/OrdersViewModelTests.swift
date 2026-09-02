//
//  OrdersViewModelTests.swift
//  trackly
//
//  Created by Aymen HECHMI on 2/9/2026.
//


import XCTest
@testable import trackly

@MainActor
final class OrdersViewModelTests: XCTestCase {

    func test_loadOrders_whenUseCaseSucceeds_shouldSetLoadedState() async {

        // GIVEN
        let expectedOrders = [
            Order(
                id: "1",
                reference: "TRK-001",
                status: .inTransit,
                expectedDeliveryDate: nil,
                totalAmount: 42.90
            )
        ]

        let useCase = MockGetOrdersUseCase(
            result: .success(expectedOrders)
        )

        let sut = OrdersViewModel(
            getOrdersUseCase: useCase
        )

        // WHEN
        await sut.loadOrders()

        // THEN
        switch sut.state {

        case let .loaded(orders):
            XCTAssertEqual(orders, expectedOrders)

        default:
            XCTFail("Expected loaded state")
        }
    }
    
    func test_loadOrders_whenOffline_shouldSetErrorState() async {

        // GIVEN
        let useCase = MockGetOrdersUseCase(
            result: .failure(OrderError.offline)
        )

        let sut = OrdersViewModel(
            getOrdersUseCase: useCase
        )

        // WHEN
        await sut.loadOrders()

        // THEN
        switch sut.state {

        case let .error(message):
            XCTAssertEqual(
                message,
                "Aucune connexion Internet."
            )

        default:
            XCTFail("Expected error state")
        }
    }
    
    func test_loadOrders_whenUnauthorized_shouldSetSessionExpiredError() async {

        // GIVEN
        let useCase = MockGetOrdersUseCase(
            result: .failure(OrderError.unauthorized)
        )

        let sut = OrdersViewModel(
            getOrdersUseCase: useCase
        )

        // WHEN
        await sut.loadOrders()

        // THEN
        switch sut.state {

        case let .error(message):
            XCTAssertEqual(
                message,
                "Votre session a expiré."
            )

        default:
            XCTFail("Expected error state")
        }
    }
    
    func test_loadOrders_whenUnexpectedError_shouldSetGenericError() async {

        // GIVEN
        let useCase = MockGetOrdersUseCase(
            result: .failure(TestError.unexpected)
        )

        let sut = OrdersViewModel(
            getOrdersUseCase: useCase
        )

        // WHEN
        await sut.loadOrders()

        // THEN
        switch sut.state {

        case let .error(message):
            XCTAssertEqual(
                message,
                "Une erreur inattendue est survenue."
            )

        default:
            XCTFail("Expected error state")
        }
    }
    
    func test_loadOrders_whileUseCaseIsExecuting_shouldSetLoadingState() async {

        // GIVEN
        let useCase = ControllableGetOrdersUseCase()

        let sut = OrdersViewModel(
            getOrdersUseCase: useCase
        )

        // WHEN
        let task = Task {
            await sut.loadOrders()
        }

        await Task.yield()

        // THEN
        guard case .loading = sut.state else {
            XCTFail("Expected loading state")
            return
        }

        // Finish the pending operation
        useCase.succeed(with: [])

        await task.value

        // Final state
        guard case let .loaded(orders) = sut.state else {
            XCTFail("Expected loaded state")
            return
        }

        XCTAssertTrue(orders.isEmpty)
    }
}

private enum TestError: Error {
    case unexpected
}
