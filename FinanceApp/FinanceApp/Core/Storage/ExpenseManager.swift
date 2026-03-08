//
//  ExpenseManager.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import Foundation

class ExpenseManager {
    
    static let shared = ExpenseManager()
    private let key = "expenses"
    
    private init() {}
    
    func saveExpense(_ expense: Expense, editingIndex: Int? = nil) {
        
        var expenses = load()
        
        if let index = editingIndex, index < expenses.count {
            expenses[index] = expense
        } else {
            expenses.append(expense)
        }
        
        
        if let encode = try? JSONEncoder().encode(expenses) {
            UserDefaults.standard.set(encode, forKey: key)
        }
        
    }
    
    func load() -> [Expense] {
        if let data = UserDefaults.standard.data(forKey: key), let expenses = try? JSONDecoder().decode([Expense].self, from: data) {
            return expenses
        }
        return []
    }
    
    func delete(at index: Int) {
        
        var expenses = load()
        guard index < expenses.count else { return }
        expenses.remove(at: index)
        if let encode = try? JSONEncoder().encode(expenses) {
            UserDefaults.standard.set(encode, forKey: key)
        }
        
    }
    
}
