//
//  SwiftDataProjectApp.swift
//  SwiftDataProject
//
//  Created by Anmol Rastogi on 28/04/26.
//

import SwiftData
import SwiftUI

@main
struct SwiftDataProjectApp: App {
    let container: ModelContainer

    init() {
        do {
            // 1. Initialize the container
            container = try ModelContainer(for: User.self)

            // 2. Check if seeding is needed
            insertSampleData(modelContext: container.mainContext)
        } catch {
            fatalError("Failed to initialize ModelContainer")
        }
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: User.self)
    }

    @MainActor
    private func insertSampleData(modelContext: ModelContext) {
//        let descriptor = FetchDescriptor<User>()
//        let existingCount = (try? modelContext.fetchCount(descriptor)) ?? 0
//
//        // Only seed if database is empty
//        guard existingCount == 0 else { return }
        try? modelContext.delete(model: User.self)

        let first = User(
            name: "Ed Sheeran",
            city: "London",
            joinDate: .now.addingTimeInterval(86400 * -10)
        )
        first.jobs = [
            Job(name: "Singer", priority: 4, owner: first),
            Job(name: "Organize sock drawer", priority: 3, owner: first),
        ]
        let second = User(
            name: "Rosa Diaz",
            city: "New York",
            joinDate: .now.addingTimeInterval(86400 * -5)
        )
        second.jobs = [
            Job(name: "Detective", priority: 5, owner: second),
            Job(name: "Knife collection curator", priority: 2, owner: second),
        ]
        let third = User(
            name: "Roy Kent",
            city: "London",
            joinDate: .now.addingTimeInterval(86400 * 5)
        )
        third.jobs = [
            Job(name: "Football coach", priority: 4, owner: third),
            Job(name: "Press interview survivor", priority: 3, owner: third),
        ]
        let fourth = User(
            name: "Johnny English",
            city: "London",
            joinDate: .now.addingTimeInterval(86400 * 10)
        )
        fourth.jobs = [
            Job(name: "Secret agent", priority: 5, owner: fourth),
            Job(name: "Accidental chaos manager", priority: 1, owner: fourth),
        ]
        modelContext.insert(first)
        modelContext.insert(second)
        modelContext.insert(third)
        modelContext.insert(fourth)
        // SwiftData autosaves, but you can be explicit
        try? modelContext.save()
    }
}
