//
//  BudgetViewModel.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import Foundation

class BudgetViewModel {
    
    private(set) var budgets: [Budget] = []
    private var expenses: [Expense] = []
    
    func loadData() {
        loadBudgets()
        loadExpenses()
    }
    
    private func loadBudgets() {
        budgets = BudgetManager.shared.load()
    }
    
    private func loadExpenses() {
        expenses = ExpenseManager.shared.load()
    }
    
    func spentAmount(for category: String) -> Double {
        return expenses
            .filter {$0.category == category}
            .reduce(0) {$0 + $1.amount}
    }
    
    func remainingBudget(for category: String) -> Double {
        let budget = budgets.first {$0.category == category}
        let spent = spentAmount(for: category)
        return (budget?.limit ?? 0) - spent
    }
    
    func warningText(for budget: Budget) -> String? {
        
        guard budget.limit > 0 else { return nil }
        
        let spent = spentAmount(for: budget.category)
        let ratio = spent / budget.limit
        let percenatge = Int((ratio * 100).rounded())
        
        switch ratio {
            
        case 0.8..<1.0:
            return "Warning \(percenatge)% of budget used"
        case let r where r >= 1.0:
            return "Over Budget \(percenatge)% of budget used"
        default:
            return nil
            
        }
        
    }
    
}
