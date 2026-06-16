//
//  ContentView.swift
//  SnowSeeker
//
//  Created by Anmol Rastogi on 02/06/26.
//

import SwiftUI

struct ContentView: View {
    @State private var searchText = ""
    @State private var favorites = Favorites()

    enum SortMode: String, CaseIterable, Identifiable {
        case `default` = "Default"
        case alphabetical = "Alphabetical"
        case country = "Country"
        var id: String { rawValue }
    }

    @State private var sortMode: SortMode = .default

    let resorts: [Resort] = Bundle.main.decode("resorts.json")

    var filteredResorts: [Resort] {
        let base: [Resort]
        if searchText.isEmpty {
            base = resorts
        } else {
            base = resorts.filter {
                $0.name.localizedStandardContains(searchText)
            }
        }

        switch sortMode {
        case .default:
            return base
        case .alphabetical:
            return base.sorted {
                $0.name.localizedCaseInsensitiveCompare($1.name)
                    == .orderedAscending
            }
        case .country:
            return base.sorted { lhs, rhs in
                if lhs.country == rhs.country {
                    return lhs.name.localizedCaseInsensitiveCompare(rhs.name)
                        == .orderedAscending
                }
                return lhs.country.localizedCaseInsensitiveCompare(rhs.country)
                    == .orderedAscending
            }
        }
    }
    var body: some View {
        NavigationSplitView {
            List(filteredResorts) { resort in
                NavigationLink(value: resort) {
                    HStack {
                        Image(resort.country)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 40, height: 25)
                            .clipShape(
                                .rect(cornerRadius: 5)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 5)
                                    .stroke(.black, lineWidth: 1)
                            )

                        VStack(alignment: .leading) {
                            Text(resort.name)
                                .font(.headline)
                            Text("\(resort.runs) runs")
                                .foregroundStyle(.secondary)
                        }
                    }
                    if favorites.contains(resort) {
                        Spacer()
                        Image(systemName: "heart.fill")
                            .accessibilityLabel("This is a favorite resort")
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("Resorts")
            .navigationDestination(for: Resort.self) { resort in
                ResortView(resort: resort)
            }
            .searchable(text: $searchText, prompt: "Search for a resort")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Menu {
                        Picker("Sort", selection: $sortMode) {
                            ForEach(SortMode.allCases) { mode in
                                Text(mode.rawValue).tag(mode)
                            }
                        }
                    } label: {
                        Label("Sort", systemImage: "arrow.up.arrow.down")
                    }
                }
            }
        } detail: {
            WelcomeView()
        }
        .environment(favorites)
    }
}

#Preview {
    ContentView()
}
