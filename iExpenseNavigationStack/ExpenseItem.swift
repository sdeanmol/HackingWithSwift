//
//  ExpenseItem.swift
//  iExpense
//
//  Created by Anmol Rastogi on 07/04/26.
//

import Foundation


struct ExpenseItem: Identifiable, Codable {
    var id = UUID()
    let name: String
    let type: String
    let amount: Double
}
