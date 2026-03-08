//
//  AddBudgetViewModel.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import Foundation

class AddBudgetViewModel {

    var category: String = ""
    var budgetLimit: String = ""
    
    let categories = [
        "Groceries",
        "Dining",
        "Transport",
        "Shopping",
        "Bills",
        "Entertainment",
        "Other"
    ]
    
    func isValid() -> Bool {
        
        guard !category.isEmpty else { return false }
        guard let _ = Double(budgetLimit) else { return false }
        
        return true
    }
    
    func createBudget() -> Budget? {
        
        guard isValid(), let limitValue = Double(budgetLimit) else { return nil }
        
        return Budget(category: category, limit: limitValue)
        
    }
    
    func saveBudget(budget: Budget) {
        
        BudgetManager.shared.saveBudget(budget)
        
    }
    
}
