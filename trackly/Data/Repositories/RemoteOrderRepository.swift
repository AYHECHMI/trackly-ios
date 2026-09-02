//
//  RemoteOrderRepository.swift
//  trackly
//
//  Created by Aymen HECHMI on 1/9/2026.
//


struct RemoteOrderRepository: OrderRepository {

    private let apiService: any OrderAPIServiceProtocol

    init(apiService: any OrderAPIServiceProtocol) {
        self.apiService = apiService
    }

    func fetchOrders() async throws -> [Order] {
        do {
            let dtoList = try await apiService.fetchOrders()

            return dtoList.map {
                $0.toDomain()
            }

        } catch let error as NetworkError {
            throw map(error)
        }
    }

    private func map(_ error: NetworkError) -> OrderError {
        switch error {

        case .noConnection:
            .offline

        case .unauthorized, .forbidden:
            .unauthorized

        case .notFound, .serverError, .timeout:
            .unavailable

        case .decodingError:
            .invalidData

        case .cancelled:
            .cancelled

        case .unknown:
            .unknown
        }
    }
}
