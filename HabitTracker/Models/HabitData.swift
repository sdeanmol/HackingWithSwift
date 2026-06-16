//
//  HabitData.swift
//  HabitTracker
//
//  Created by Anmol Rastogi on 12/04/26.
//

import Foundation
import Observation

@Observable
class HabitData {
    var activities = [HabitItem]() {
        didSet {
            if let encoded = try? JSONEncoder().encode(activities) {
                UserDefaults.standard.set(encoded, forKey: "Activities")
            }
        }
    }

    init() {
        if let savedItems = UserDefaults.standard.data(forKey: "Activities") {
            if let decodedItems = try? JSONDecoder().decode([HabitItem].self, from: savedItems) {
                activities = decodedItems
                return
            }
        }
        activities = []
    }
}
