//
//  UserDetailView.swift
//  Friendface
//
//  Created by Anmol Rastogi on 01/05/26.
//

import SwiftUI

struct UserDetailView: View {
    let user: User

    var body: some View {
        List {
            // 1. Profile Header
            Section {
                VStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(
                                user.isActive
                                    ? .green.opacity(0.2)
                                    : .secondary.opacity(0.2)
                            )
                            .frame(width: 100, height: 100)

                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                            .foregroundStyle(
                                user.isActive ? .green : .secondary
                            )
                    }

                    Text(user.name)
                        .font(.title.bold())

                    Text(user.company)
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical)
            }
            .listRowBackground(Color.clear)

            // 2. Status & Bio
            Section("About") {
                Text(user.about)
                    .padding(.vertical, 5)

                LabeledContent(
                    "Status",
                    value: user.isActive ? "Active" : "Inactive"
                )
                LabeledContent("Age", value: "\(user.age)")
                LabeledContent(
                    "Member Since",
                    value: user.registered.formatted(
                        date: .long,
                        time: .omitted
                    )
                )
            }

            // 3. Contact Details
            Section("Contact Information") {
                LabeledContent("Email", value: user.email)
                LabeledContent("Address", value: user.address)
            }

            // 4. Tags (using a Flow Layout style)
            Section("Tags") {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(user.tags, id: \.self) { tag in
                            Text(tag)
                                .font(.caption.bold())
                                .padding(8)
                                .background(.blue.opacity(0.1))
                                .foregroundStyle(.blue)
                                .clipShape(Capsule())
                        }
                    }
                }
            }

            // 5. Friends
            Section("Friends") {
                ForEach(user.friends) { friend in
                    NavigationLink(value: friend) {
                        Label(friend.name, systemImage: "person.2")
                    }
                }
            }
        }
        .navigationTitle(user.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    UserDetailView(user: User())
}
