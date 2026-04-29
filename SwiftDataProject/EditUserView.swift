//
//  EditUserView.swift
//  SwiftDataProject
//
//  Created by Anmol Rastogi on 28/04/26.
//

import SwiftData
import SwiftUI

struct EditUserView: View {
    @Environment(\.modelContext) private var modelContext
    @Bindable var user: User

    var body: some View {
        Form {
            Section("User Details") {
                TextField("Name", text: $user.name)
                TextField("City", text: $user.city)
                DatePicker("Join Date", selection: $user.joinDate)
            }

            Section("Jobs") {
                if user.jobs.isEmpty {
                    Text("No jobs yet")
                        .foregroundStyle(.secondary)
                }

                ForEach(user.jobs) { job in
                    EditableJobRow(job: job)
                }
                .onDelete(perform: deleteJobs)

                Button("Add Job", systemImage: "plus", action: addJob)
            }
        }
        .navigationTitle("Edit User")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func addJob() {
        let job = Job(name: "", priority: 1, owner: user)
        modelContext.insert(job)
        user.jobs.append(job)
    }

    private func deleteJobs(at offsets: IndexSet) {
        for index in offsets {
            let job = user.jobs[index]
            modelContext.delete(job)
        }

        user.jobs.remove(atOffsets: offsets)
    }
}

private struct EditableJobRow: View {
    @Bindable var job: Job

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            TextField("Job Name", text: $job.name)
            Stepper("Priority: \(job.priority)", value: $job.priority, in: 1 ... 5)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: User.self, Job.self, configurations: config)
        let user = User(name: "Taylor Swift", city: "Nashville", joinDate: .now)
        user.jobs = [
            Job(name: "Songwriter", priority: 5, owner: user)
        ]
        return EditUserView(user: user)
            .modelContainer(container)
    } catch {
        return Text("Failed to create container: \(error.localizedDescription)")
    }
}
