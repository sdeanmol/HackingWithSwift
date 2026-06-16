//
//  ContentView.swift
//  NavigationStack
//
//  Created by Anmol Rastogi on 11/04/26.
//

import SwiftUI

struct ContentView: View {
    @State private var path = [Int]()

    var body: some View {
        NavigationStack(path: $path) {
            DetailView(path: $path, number: 0)
                .navigationDestination(for: Int.self) { i in
                    DetailView(path: $path, number: i)
                }
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
