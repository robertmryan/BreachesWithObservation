//
//  ApiManager.swift
//  MyApp
//
//  Created by Robert Ryan on 9/27/25.
//

import Foundation

class ApiManager {
    static let shared = ApiManager()

    private let baseUrl = URL(string: "https://httpbin.org")!
    private let breachesExtensionURL = "json"

    private let networkManager: NetworkManagerProtocol

    init(networkManager: NetworkManagerProtocol = NetworkManager.shared) {
        self.networkManager = networkManager
    }

    func breaches() async throws -> [Breach] {
        let url = baseUrl.appending(path: breachesExtensionURL)
        let data = try await networkManager.data(from: url)

        let responseObject = try JSONDecoder().decode(BreachResponse.self, from: data)

        return responseObject.payload.breaches
    }
}
