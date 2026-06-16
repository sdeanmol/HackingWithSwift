//
//  HotProspectsApp.swift
//  HotProspects
//
//  Created by Anmol Rastogi on 26/05/26.
//

import SwiftData
import SwiftUI

@main
struct HotProspectsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Prospect.self)
    }
}
