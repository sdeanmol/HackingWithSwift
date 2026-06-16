//
//  Favorites.swift
//  SnowSeeker
//
//  Created by Anmol Rastogi on 02/06/26.
//

import SwiftUI

@Observable
class Favorites {
    // the actual resorts the user has favorited
    private var resorts: Set<String>

    // the key we're using to read/write in UserDefaults
    private let key = "Favorites"

    init() {
        // load our saved data
        if let data = UserDefaults.standard.data(forKey: key) {
            do {
                let decoded = try JSONDecoder().decode(
                    Set<String>.self,
                    from: data
                )
                self.resorts = decoded
                return
            } catch {
                self.resorts = []
            }
        }

        // still here? Use an empty set
        self.resorts = []
    }

    // returns true if our set contains this resort
    func contains(_ resort: Resort) -> Bool {
        resorts.contains(resort.id)
    }

    // adds the resort to our set and saves the change
    func add(_ resort: Resort) {
        resorts.insert(resort.id)
        save()
    }

    // removes the resort from our set and saves the change
    func remove(_ resort: Resort) {
        resorts.remove(resort.id)
        save()
    }

    func save() {
        do {
            let data = try JSONEncoder().encode(resorts)
            UserDefaults.standard.set(data, forKey: key)
        } catch {
            // handle encoding error if needed
        }
    }
}
