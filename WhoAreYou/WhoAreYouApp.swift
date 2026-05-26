//
//  WhoAreYouApp.swift
//  WhoAreYou
//
//  Created by Anmol Rastogi on 21/05/26.
//

import SwiftUI
import SwiftData

@main
struct WhoAreYouApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: User.self)
    }
}
