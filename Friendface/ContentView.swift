//
//  ContentView.swift
//  Friendface
//
//  Created by Anmol Rastogi on 01/05/26.
//

import SwiftData
import SwiftUI

struct ContentView: View {

    @Query(sort: \User.name) var users: [User] = []
    @Environment(\.modelContext) var modelContext
    @State private var showActiveOnly = false

    var filteredUsers: [User] {
        if showActiveOnly {
            return users.filter { $0.isActive }
        } else {
            return users
        }
    }
    var body: some View {
        NavigationStack {
            List {
                Section {
                    Toggle("Show active users only", isOn: $showActiveOnly)
                }

                Section("Users") {
                    // Use the filtered property here!
                    ForEach(filteredUsers) { user in
                        NavigationLink(value: user) {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(user.name)
                                        .font(.headline)
                                    Text(user.isActive ? "Active" : "Offline")
                                        .font(.caption)
                                        .foregroundStyle(
                                            user.isActive ? .green : .secondary
                                        )
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Friendface")
            .navigationDestination(for: User.self) { user in
                UserDetailView(user: user)
            }
            .navigationDestination(for: Friend.self) { friend in
                // You could fetch the full User object for this friend here
                if let user = users.first(where: { $0.id == friend.id }) {
                    UserDetailView(user: user)
                } else {
                    // This only shows if the friend ID doesn't exist in your users array
                    ContentUnavailableView {
                        Label("User Not Found", systemImage: "person.slash")
                    } description: {
                        Text(
                            "Connection details for \(friend.name) are unavailable."
                        )
                    }
                }
            }
            .task {
                // Only fetch if we don't have data yet
                if users.isEmpty {
                    await loadData()
                }
            }
        }
    }

    func loadData() async {
        // 1. Create the URL

        guard users.isEmpty else { return }

        guard
            let url = URL(
                string:
                    "https://www.hackingwithswift.com/samples/friendface.json"
            )
        else {
            print("Invalid URL")
            return
        }

        do {
            // 2. Fetch the data
            let (data, _) = try await URLSession.shared.data(from: url)

            // 3. Decode the data
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601  // Handles "2015-11-10T01:47:18-00:00"

            let decodedUsers = try decoder.decode([User].self, from: data)

            for user in decodedUsers {
                modelContext.insert(user)
            }

            // 4. Update your UI (Example: self.users = users)
            print("Successfully decoded \(users.count) users.")

        } catch {
            print("Download failed: \(error.localizedDescription)")
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: User.self, configurations: config)
    
    // 1. Create the friend objects
    let friend1 = Friend(id: "2", name: "Taylor Swift")
    let friend2 = Friend(id: "3", name: "Paul Hudson")
    
    // 2. Create the user with those friends
    let user = User(
        id: "1",
        isActive: true,
        name: "Anmol",
        age: 25,
        company: "Apple",
        email: "anmol@example.com",
        address: "123 Swift Lane",
        about: "Learning SwiftUI on Day 61!",
        registered: .now,
        tags: ["Swift", "iOS"],
        friends: [friend1, friend2] // Add them here
    )
    
    // 3. Insert the user (SwiftData will handle the friends automatically)
    container.mainContext.insert(user)

    return ContentView()
        .modelContainer(container)
}
