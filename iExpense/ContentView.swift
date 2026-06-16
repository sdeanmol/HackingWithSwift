//
//  ContentView.swift
//  iExpense
//
//  Created by Anmol Rastogi on 06/04/26.
//

import SwiftUI

struct ContentView: View {
    @State private var expenses = Expenses()
    @State private var showingAddExpense = false
    
    var body: some View {
        NavigationStack {
            List {
                // First Section: Personal
                Section("Personal") {
                    ForEach(expenses.items.filter { $0.type == "Personal" }) { item in
                        ExpenseRow(item: item)
                    }
                    .onDelete { offsets in
                        removeItems(at: offsets, in: "Personal")
                    }
                }
                
                // Second Section: Business
                Section("Business") {
                    ForEach(expenses.items.filter { $0.type == "Business" }) { item in
                        ExpenseRow(item: item)
                    }
                    .onDelete { offsets in
                        removeItems(at: offsets, in: "Business")
                    }
                }
            }
            .navigationTitle("iExpense")
            .toolbar {
                Button("Add Expense", systemImage: "plus") {
                    showingAddExpense = true
                }
            }
        }.sheet(isPresented: $showingAddExpense) {
            AddView(expenses: expenses)
        }
    }
    
    func removeItems(at offsets: IndexSet, in type: String) {
        let filteredItems = expenses.items.filter { $0.type == type }
        
        for offset in offsets {
            let itemToDelete = filteredItems[offset]
            if let index = expenses.items.firstIndex(where: { $0.id == itemToDelete.id }) {
                expenses.items.remove(at: index)
            }
        }
    }
}
#Preview {
    ContentView()
}
