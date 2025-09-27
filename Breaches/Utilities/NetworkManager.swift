//
//  NetworkManager.swift
//  MyApp
//
//  Created by Robert Ryan on 9/27/25.
//

import Foundation

protocol NetworkManagerProtocol {
    func data(from url: URL) async throws -> Data
}

class NetworkManager: NetworkManagerProtocol {
    static let shared = NetworkManager()

    enum HTTPError: Error {
        case invalidURL
        case invalidResponse(Data, URLResponse)
    }

    public func data(from url: URL) async throws -> Data {
        let (data, response) = try await URLSession.shared.data(from: url)

        guard
            let response = response as? HTTPURLResponse,
            200 ..< 300 ~= response.statusCode
        else {
            throw HTTPError.invalidResponse(data, response)
        }

        return data
    }
}
