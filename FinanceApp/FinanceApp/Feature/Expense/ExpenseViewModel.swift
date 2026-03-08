//
//  ExpenseViewModel.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import Foundation

class ExpenseViewModel {
    
    private(set) var expenses: [Expense] = []
    
    func loadExpenses() {
        
        expenses = ExpenseManager.shared.load()
        
    }
    
    func deleteExpense(at index: Int) {
        
        ExpenseManager.shared.delete(at: index)
        loadExpenses()
        
    }
    
}
