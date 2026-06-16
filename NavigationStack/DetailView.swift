//
//  DetailView.swift
//  NavigationStack
//
//  Created by Anmol Rastogi on 11/04/26.
//

import SwiftUI

struct DetailView: View {
    @Binding var path: [Int]
    var number: Int

    var body: some View {
        Text("You came from \(number)")
        NavigationLink("Go to Random Number", value: Int.random(in: 1...1000))
            .navigationTitle("Number: \(number)")
            .toolbar {
                Button("Home") {
                    path.removeAll()
                }
            }
    }
}

#Preview {
    @Previewable @State var path = [1]

    DetailView(path: $path, number: 5)
}
