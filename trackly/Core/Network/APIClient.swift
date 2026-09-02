//
//  APIClientProtocol.swift
//  trackly
//
//  Created by Aymen HECHMI on 1/9/2026.
//


import Alamofire
import Foundation

protocol APIClientProtocol: Sendable {
    func request<T: Decodable & Sendable>(
        _ endpoint: APIEndpoint,
        as type: T.Type
    ) async throws -> T
}

struct APIClient: APIClientProtocol {

    func request<T: Decodable & Sendable>(
        _ endpoint: APIEndpoint,
        as type: T.Type
    ) async throws -> T {

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601

        do {
            return try await AF
                .request(
                    endpoint.url,
                    method: .get
                )
                .validate(statusCode: 200..<300)
                .serializingDecodable(
                    T.self,
                    decoder: decoder
                )
                .value

        } catch let error as AFError {
            throw map(error)
        }
    }

    private func map(_ error: AFError) -> NetworkError {

        if error.isExplicitlyCancelledError {
            return .cancelled
        }

        if let urlError = error.underlyingError as? URLError {
            switch urlError.code {
            case .notConnectedToInternet,
                 .networkConnectionLost:
                return .noConnection

            case .timedOut:
                return .timeout

            case .cancelled:
                return .cancelled

            default:
                break
            }
        }

        if case let .responseValidationFailed(reason) = error,
           case let .unacceptableStatusCode(code) = reason {

            switch code {
            case 401:
                return .unauthorized

            case 403:
                return .forbidden

            case 404:
                return .notFound

            case 500...599:
                return .serverError

            default:
                return .unknown
            }
        }

        if case .responseSerializationFailed = error {
            return .decodingError
        }

        return .unknown
    }
}
