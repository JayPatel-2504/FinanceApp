//
//  AddExpenseViewModel.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import Foundation

class AddExpenseViewModel {
    
    var title: String = ""
    var amount: String = ""
    var category: String = ""
    var date: Date = Date()
    var recurring: String = ""
    
    let categories = [
        "Groceries",
        "Dining",
        "Transport",
        "Shopping",
        "Bills",
        "Entertainment",
        "Other"
    ]
    
    let recurringOptions = [
        "None",
        "Daily",
        "Weekly",
        "Monthly"
    ]
    
    func isValid() -> Bool {
        
        guard !title.isEmpty else { return false }
        guard let _ = Double(amount) else { return false }
        guard !category.isEmpty else { return false }
        
        return true
    }
    
    func createExpanse() -> Expense? {
        
        guard isValid(), let amountValue = Double(amount) else {
            return nil
        }
        
        return Expense(
            title: title, amount: amountValue, category: category, date: date, recurring: recurring
        )
        
    }
    
    func saveExpense(_ expense: Expense, editingIndex: Int?) {
        ExpenseManager.shared.saveExpense(expense, editingIndex: editingIndex)
    }
    
}
