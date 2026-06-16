//
//  ContentView.swift
//  ViewsAndModifiers
//
//  Created by Anmol Rastogi on 30/03/26.
//

import SwiftUI

struct ContentView: View {
    let motto1 = Text("Draco dormiens")
    let motto2 = Text("nunquam titillandus")
    @State private var name = ""

        // ✅ This works because it's computed
        var nameField: some View {
            TextField("Enter name", text: $name)
                .padding()
                .background(.secondary.opacity(0.2))
        }
    
    var body: some View {
        VStack {
            motto1
            motto2
        }
    }
}

#Preview {
    ContentView()
}
