//
//  BreachResponse.swift
//  MyApp
//
//  Created by Robert Ryan on 9/27/25.
//

import Foundation

// MARK: - BreachResponse (top-level)
nonisolated struct BreachResponse: Decodable {
    let payload: Slideshow

    enum CodingKeys: String, CodingKey {
        case payload = "slideshow"
    }
}

// MARK: - Slideshow
nonisolated struct Slideshow: Decodable {
    let author: String
    let date: String
    let title: String
    let breaches: [Breach]

    enum CodingKeys: String, CodingKey {
        case author, date, title, breaches = "slides"
    }
}
