//
//  BudgetManager.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import Foundation

class BudgetManager {
    
    static let shared = BudgetManager()
    private let key = "budgets"
    
    private init() {}
    
    func saveBudget(_ budget: Budget) {
        
        var budgets = load()
        
        if let index = budgets.firstIndex(where: { $0.category == budget.category }){
            budgets[index] = budget
        } else {
            budgets.append(budget)
        }
        
        if let encode = try? JSONEncoder().encode(budgets) {
            UserDefaults.standard.set(encode, forKey: key)
        }
        
    }
    
    func load() -> [Budget] {
        if let data = UserDefaults.standard.data(forKey: key), let budgets = try? JSONDecoder().decode([Budget].self, from: data) {
            return budgets
        }
        return []
    }
    
    func delete(at index: Int) {
        
        var budgets = load()
        guard index < budgets.count else { return }
        budgets.remove(at: index)
        if let encode = try? JSONEncoder().encode(budgets) {
            UserDefaults.standard.set(encode, forKey: key)
        }
        
    }
    
}
