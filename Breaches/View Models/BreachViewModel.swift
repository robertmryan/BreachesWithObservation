//
//  BreachViewModel.swift
//  MyApp
//
//  Created by Robert Ryan on 9/27/25.
//

import Foundation
import Observation

@Observable
class BreachViewModel {
    var breaches: [Breach] = []

    @ObservationIgnored private let apiManager: ApiManager

    /// Initializer
    ///
    /// - Parameter apiManager: In unit tests, you might instantiate this with:
    ///
    ///       let viewModel = BreachViewModel(
    ///           apiManager: ApiManager(networkManager: mockedNetworkManager)
    ///       )

    init(apiManager: ApiManager = .shared) {
        self.apiManager = apiManager
    }

    func fetchBreaches() async throws {
        self.breaches = try await apiManager.breaches()
    }
}
