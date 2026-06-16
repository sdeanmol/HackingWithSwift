//
//  Card.swift
//  Flashzilla
//
//  Created by Anmol Rastogi on 28/05/26.
//

struct Card: Codable {
    var prompt: String
    var answer: String

    static let example = Card(
        prompt: "Who played the 13th Doctor in Doctor Who?",
        answer: "Jodie Whittaker"
    )
}
