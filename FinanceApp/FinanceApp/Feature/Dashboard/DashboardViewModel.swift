//
//  DashboardViewModel.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import Foundation

class DashboardViewModel {
    
    private(set) var expenses: [Expense] = []
    private(set) var budgets: [Budget] = []
    
    func loadData() {
        loadExpenses()
        loadBudgets()
    }
    
    func totalExpense() -> Double {
        return expenses.reduce(0) { $0+$1.amount }
    }
    
    func totalBudget() -> Double {
        return budgets.reduce(0) { $0+$1.limit }
    }
    
    func remainingBudget() -> Double {
        return totalBudget() - totalExpense()
    }
    
    func recentTransactions() -> [Expense] {
        return expenses
            .sorted { $0.date > $1.date }
            .prefix(5)
            .map{$0}
    }
    
    func spentAmount(for category: String) -> Double {
        return expenses
            .filter {$0.category == category}
            .reduce(0) {$0 + $1.amount}
    }
    
    func remainingAmount(for category: String) -> Double {
        
        let budget = budgets.first {$0.category == category}
        let spent = spentAmount(for: category)
        return (budget?.limit ?? 0) - spent
    }
    
    private func loadExpenses() {
        expenses = ExpenseManager.shared.load()
    }
    
    private func loadBudgets() {
        budgets = BudgetManager.shared.load()
    }
    
}
