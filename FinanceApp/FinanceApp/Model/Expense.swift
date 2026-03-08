//
//  Expanse.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import Foundation

struct Expense: Codable {
    var title: String
    var amount: Double
    var category: String
    var date: Date
    var recurring: String
}
