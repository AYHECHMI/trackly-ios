//
//  AppContainer.swift
//  trackly
//
//  Created by Aymen HECHMI on 1/9/2026.
//


@MainActor
final class AppContainer {

    private let orderRepository: any OrderRepository

    init(useMock: Bool = false) {
        if useMock {
            orderRepository = MockOrderRepository()
        } else {
            let apiClient = APIClient()
            
            let apiService = OrderAPIService(
                apiClient: apiClient
            )
            
            orderRepository = RemoteOrderRepository(
                apiService: apiService
            )
        }
    }

    func makeOrdersViewModel() -> OrdersViewModel {
        let useCase = GetOrdersUseCase(
            repository: orderRepository
        )

        return OrdersViewModel(
            getOrdersUseCase: useCase
        )
    }
}
