//
//  FriendfaceApp.swift
//  Friendface
//
//  Created by Anmol Rastogi on 01/05/26.
//

import SwiftData
import SwiftUI

@main
struct FriendfaceApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: User.self)
    }
}
