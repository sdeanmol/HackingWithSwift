//
//  ExpenseRow.swift
//  iExpense
//
//  Created by Anmol Rastogi on 07/04/26.
//
import SwiftUI

struct ExpenseRow: View {
    let item: ExpenseItem

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(item.name)
                    .font(.headline)
                Text(item.type)
            }
            Spacer()
            Text(
                item.amount,
                format: .currency(
                    code: Locale.current.currency?.identifier ?? "USD"
                )
            )
            .foregroundStyle(
                item.amount < 10 ? .green : item.amount < 100 ? .orange : .red
            )
            .fontWeight(item.amount > 100 ? .bold : .regular)
        }
        // 1. Tell SwiftUI this row is a single, custom accessibility element
        .accessibilityElement()
        // 2. Set the combined Name and Value as the primary label
        .accessibilityLabel(
            "\(item.name), \(item.amount.formatted(.currency(code: Locale.current.currency?.identifier ?? "USD")))"
        )
        // 3. Move the type into the hint
        .accessibilityHint(item.type)
    }
}
