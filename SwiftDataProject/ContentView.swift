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
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add User", systemImage: "plus") {
                        let user = User(name: "", city: "", joinDate: .now)
                        modelContext.insert(user)
                        path = [user]
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(
                        showingUpcomingOnly ? "Show Everyone" : "Show Upcoming"
                    ) {
                        showingUpcomingOnly.toggle()
                    }
                }
            }
        }

    }
}

#Preview {
    ContentView().modelContainer(for: User.self, inMemory: true)
}
