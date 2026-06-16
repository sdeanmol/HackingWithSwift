//
//  AddActivityView.swift
//  HabitTracker
//
//  Created by Anmol Rastogi on 12/04/26.
//

import SwiftUI

struct AddActivityView: View {
    @Environment(\.dismiss) var dismiss
    var data: HabitData

    @State private var title = ""
    @State private var description = ""

    var body: some View {
        NavigationStack {
            Form {
                TextField("Title", text: $title)
                TextField("Description", text: $description)
            }
            .navigationTitle("Add New Activity")
            .toolbar {
                Button("Save") {
                    let item = HabitItem(title: title, description: description, completionCount: 0)
                    data.activities.append(item)
                    dismiss()
                }
            }
        }
    }
}
