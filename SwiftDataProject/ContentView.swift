//
//  ContentView.swift
//  SwiftDataProject
//
//  Created by Anmol Rastogi on 28/04/26.
//

import SwiftData
import SwiftUI

struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @State private var showingUpcomingOnly = false
    //    @Query(
    //        filter: #Predicate<User> { user in
    //            user.name.localizedStandardContains("R") && user.city == "London"
    //        },
    //        sort: \User.name
    //    ) var users: [User]
    @State private var path = [User]()
    @State private var sortOrder = [
        SortDescriptor(\User.name),
        SortDescriptor(\User.joinDate),
    ]
    var body: some View {
        NavigationStack(path: $path) {
            //            List(users) { user in
            //                NavigationLink(value: user) {
            //                    Text(user.name)
            //                }
            //            }
            UsersView(
                minimumJoinDate: showingUpcomingOnly ? .now : .distantPast,
                sortOrder: sortOrder
            )
            .navigationTitle("Users")
            .navigationDestination(for: User.self) { user in
                EditUserView(user: user)
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Menu("Sort", systemImage: "arrow.up.arrow.down") {
                        Picker("Sort", selection: $sortOrder) {
                            Text("Sort by Name")
                                .tag([
                                    SortDescriptor(\User.name),
                                    SortDescriptor(\User.joinDate),
                                ])

                            Text("Sort by Join Date")
                                .tag([
                                    SortDescriptor(\User.joinDate),
                                    SortDescriptor(\User.name),
                                ])
                        }
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(
                        showingUpcomingOnly ? "Show Everyone" : "Show Upcoming"
                    ) {
                        showingUpcomingOnly.toggle()
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add User", systemImage: "plus") {
                        let user = User(name: "", city: "", joinDate: .now)
                        modelContext.insert(user)
                        path = [user]
                    }
                }
            }
        }
    }
}

// Below code is a Closure and () will run it immediately.
// This code is just to support #Preview and is not needed to run the app
private let previewContainer: ModelContainer = {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: User.self, configurations: config)

    let context = container.mainContext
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

    context.insert(first)
    context.insert(second)
    context.insert(third)
    context.insert(fourth)

    return container
}()

#Preview {
    ContentView()
        .modelContainer(previewContainer)
}
