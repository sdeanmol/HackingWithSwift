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

struct Page: Codable {
    let pageid, ns: Int
    let title: String
    let index: Int
    let coordinates: [Coordinate]
    let thumbnail: Thumbnail?
    let terms: Terms
}

struct Coordinate: Codable {
    let lat, lon: Double
    let primary: String
    let globe: Globe
}

enum Globe: String, Codable {
    case earth = "earth"
}

struct Terms: Codable {
    let description: [String]
}

struct Thumbnail: Codable {
    let source: String
    let width, height: Int
}
