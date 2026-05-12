//
//  Result.swift
//  Bucket List
//
//  Created by Anmol Rastogi on 12/05/26.
//

import Foundation

struct Result: Codable {
    let query: Query
}

struct Query: Codable {
    let pages: [Int: Page]
}

struct Page: Codable, Equatable, Comparable {
    let pageid, ns: Int
    let title: String
    let index: Int
    let coordinates: [Coordinate]
    let thumbnail: Thumbnail?
    let terms: Terms?

    var description: String {
        terms?.description.first ?? "No description available"
    }
    
    static func <(lhs: Page, rhs: Page) -> Bool {
        lhs.title < rhs.title
    }
}

struct Coordinate: Codable, Equatable {
    let lat, lon: Double
    let primary: String
    let globe: Globe
}

enum Globe: String, Codable, Equatable {
    case earth = "earth"
}

struct Terms: Codable, Equatable {
    let description: [String]
}

struct Thumbnail: Codable, Equatable {
    let source: String
    let width, height: Int
}
