//
//  Breach.swift
//  MyApp
//
//  Created by Robert Ryan on 9/27/25.
//

import Foundation

// MARK: - Breach

nonisolated struct Breach: Decodable, Hashable {
    let title: String
    let type: String
    let items: [String]? // Present only for slides that include bullet items
}
