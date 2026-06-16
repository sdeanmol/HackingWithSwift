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
            Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                .foregroundStyle(item.amount < 10 ? .green : item.amount < 100 ? .orange : .red)
                .fontWeight(item.amount > 100 ? .bold : .regular)
        }
    }
}
