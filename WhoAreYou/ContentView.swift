//
//  ContentView.swift
//  WhoAreYou
//
//  Created by Anmol Rastogi on 21/05/26.
//

import SwiftUI
import SwiftData
import PhotosUI

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: [SortDescriptor(\User.firstname), SortDescriptor(\User.lastname)]) private var users: [User]

    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var pendingPhotoData: Data?
    @State private var isShowingNamePrompt = false

    var body: some View {
        NavigationStack {
            Group {
                if users.isEmpty {
                    ContentUnavailableView(
                        "No Users",
                        systemImage: "person.crop.circle.badge.questionmark",
                        description: Text("Saved users will appear here.")
                    )
                } else {
                    List(users) { user in
                        NavigationLink {
                            UserDetailView(user: user)
                        } label: {
                            UserRowView(user: user)
                        }
                    }
                }
            }
            .navigationTitle("Users")
            .toolbar {
                PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                    Image(systemName: "plus")
                }
                .accessibilityLabel("Add User")
            }
            .onChange(of: selectedPhotoItem) { _, newPhotoItem in
                guard let newPhotoItem else { return }

                Task {
                    await importPhoto(from: newPhotoItem)
                }
            }
            .sheet(isPresented: $isShowingNamePrompt) {
                if let pendingPhotoData {
                    NewUserNameView(photoData: pendingPhotoData) { firstname, lastname in
                        saveUser(firstname: firstname, lastname: lastname, photoData: pendingPhotoData)
                    }
                }
            }
        }
    }

    private func importPhoto(from photoItem: PhotosPickerItem) async {
        guard let photoData = try? await photoItem.loadTransferable(type: Data.self) else {
            selectedPhotoItem = nil
            return
        }

        pendingPhotoData = photoData
        isShowingNamePrompt = true
    }

    private func saveUser(firstname: String, lastname: String, photoData: Data) {
        let user = User(firstname: firstname, lastname: lastname, photo: photoData)
        modelContext.insert(user)

        pendingPhotoData = nil
        selectedPhotoItem = nil
        isShowingNamePrompt = false
    }
}

private struct NewUserNameView: View {
    let photoData: Data
    let onSave: (String, String) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var firstname = ""
    @State private var lastname = ""

    private var canSave: Bool {
        !firstname.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
        !lastname.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack {
                        Spacer()
                        UserPhotoView(photoData: photoData, size: 160)
                        Spacer()
                    }
                    .listRowBackground(Color.clear)
                }

                Section("Name") {
                    TextField("First name", text: $firstname)
                        .textContentType(.givenName)

                    TextField("Last name", text: $lastname)
                        .textContentType(.familyName)
                }
            }
            .navigationTitle("Name Photo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        onSave(
                            firstname.trimmingCharacters(in: .whitespacesAndNewlines),
                            lastname.trimmingCharacters(in: .whitespacesAndNewlines)
                        )
                    }
                    .disabled(!canSave)
                }
            }
        }
    }
}

private struct UserRowView: View {
    let user: User

    var body: some View {
        HStack(spacing: 12) {
            UserPhotoView(photoData: user.photo, size: 44)

            Text(fullName)
                .font(.body)
                .lineLimit(1)
        }
        .padding(.vertical, 4)
    }

    private var fullName: String {
        [user.firstname, user.lastname]
            .filter { !$0.isEmpty }
            .joined(separator: " ")
    }
}

private struct UserDetailView: View {
    let user: User

    var body: some View {
        VStack(spacing: 20) {
            UserPhotoView(photoData: user.photo, size: 180)

            Text(fullName)
                .font(.title2)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .padding(.top, 48)
        .padding(.horizontal)
        .navigationTitle("User Details")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var fullName: String {
        [user.firstname, user.lastname]
            .filter { !$0.isEmpty }
            .joined(separator: " ")
    }
}

private struct UserPhotoView: View {
    let photoData: Data
    let size: CGFloat

    var body: some View {
        Group {
            if let image = UIImage(data: photoData) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(.secondary)
                    .padding(size * 0.12)
            }
        }
        .frame(width: size, height: size)
        .background(.secondary.opacity(0.12))
        .clipShape(Circle())
    }
}

#Preview {
    ContentView()
        .modelContainer(for: User.self, inMemory: true)
}
