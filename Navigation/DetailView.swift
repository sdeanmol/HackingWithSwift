//
//  DetailView.swift
//  Navigation
//
//  Created by Anmol Rastogi on 09/04/26.
//
import SwiftUI

struct DetailView: View {
    var number: Int

    var body: some View {
        Text("Detail View \(number)")
    }

    init(number: Int) {
        self.number = number
        print("Creating detail view \(number)")
    }
}
