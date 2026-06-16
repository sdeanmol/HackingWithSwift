//
//  HabitItem.swift
//  HabitTracker
//
//  Created by Anmol Rastogi on 12/04/26.
//

import Foundation

struct HabitItem: Identifiable, Codable, Equatable {
    var id = UUID()
    let title: String
    let description: String
    var completionCount: Int
}
