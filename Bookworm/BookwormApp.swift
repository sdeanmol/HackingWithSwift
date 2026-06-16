//
//  BookwormApp.swift
//  Bookworm
//
//  Created by Anmol Rastogi on 16/04/26.
//

import SwiftData
import SwiftUI

@main
struct BookwormApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Book.self)
    }
}
