//
//  ContentView.swift
//  HabitTracker
//
//  Created by Anmol Rastogi on 12/04/26.
//

import SwiftUI

struct ContentView: View {
    @State private var data = HabitData()
    @State private var showingAddActivity = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(data.activities) { activity in
                    NavigationLink(destination: ActivityDetailView(data: data, activity: activity)) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(activity.title)
                                    .font(.headline)
                                Text(activity.description)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Text("\(activity.completionCount)")
                                .font(.caption.bold())
                                .padding(6)
                                .background(.blue.opacity(0.1))
                                .clipShape(Circle())
                        }
                    }
                }
                .onDelete(perform: removeItems)
            }
            .navigationTitle("HabitTracker")
            .toolbar {
                Button("Add Activity", systemImage: "plus") {
                    showingAddActivity = true
                }
            }
            .sheet(isPresented: $showingAddActivity) {
                AddActivityView(data: data)
            }
        }
    }
    
    func removeItems(at offsets: IndexSet) {
        data.activities.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
