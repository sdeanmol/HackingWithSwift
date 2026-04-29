//
//  UsersView.swift
//  SwiftDataProject
//
//  Created by Anmol Rastogi on 28/04/26.
//

import SwiftData
import SwiftUI

struct UsersView: View {
    @Environment(\.modelContext) private var modelContext
    @Query var users: [User]

    init(minimumJoinDate: Date, sortOrder: [SortDescriptor<User>]) {
        _users = Query(
            filter: #Predicate<User> { user in
                user.joinDate >= minimumJoinDate
            },
            sort: sortOrder
        )
    }

    var body: some View {
        List {
            ForEach(users) { user in
                NavigationLink(value: user) {
                    HStack {
                        Text(user.name)

                        Spacer()

                        Text(String(user.jobs.count))
                            .fontWeight(.black)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(.blue)
                            .foregroundStyle(.white)
                            .clipShape(.capsule)
                    }
                }
            }.onDelete(perform: deleteUser)
        }
    }

    private func deleteUser(at offsets: IndexSet) {
        for index in offsets {
            let user = users[index]
            modelContext.delete(user)
        }
    }
}

#Preview {
    UsersView(minimumJoinDate: .now, sortOrder: [SortDescriptor(\User.name)])
        .modelContainer(for: User.self)
}
