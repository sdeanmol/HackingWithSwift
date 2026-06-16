//
//  ActivityDetailView.swift
//  HabitTracker
//
//  Created by Anmol Rastogi on 12/04/26.
//


import SwiftUI

struct ActivityDetailView: View {
    var data: HabitData
    var activity: HabitItem

    var body: some View {
        List {
            Section("Description") {
                Text(activity.description)
            }

            Section("Progress") {
                HStack {
                    Text("Completed \(activity.completionCount) times")
                    Spacer()
                    Button {
                        var newActivity = activity
                        newActivity.completionCount += 1
                        
                        if let index = data.activities.firstIndex(of: activity) {
                            data.activities[index] = newActivity
                        }
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
        }
        .navigationTitle(activity.title)
    }
}