//
//  ExpenseViewController.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import UIKit

class ExpenseViewController: UIViewController {
    
    @IBOutlet weak var addExpenseButton: UIButton!
    @IBOutlet weak var expenseTableView: UITableView!
    
    private let viewModel = ExpenseViewModel()
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        setupUI()
        setupTableView()
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(currencyDidChange),
            name: .currencyDidChange,
            object: nil
        )
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        viewModel.loadExpenses()
        expenseTableView.reloadData()
    }
    

}

extension ExpenseViewController {
    
    private func setupUI() {
        title = "Expanses"
    }
    
    private func setupTableView(){
        
        expenseTableView.delegate = self
        expenseTableView.dataSource = self
        
        
        expenseTableView.register(UINib(nibName: "ExpenseCell", bundle: nil), forCellReuseIdentifier: "ExpenseCell")
    }
    
}

extension ExpenseViewController {
    
    @objc private func currencyDidChange() {
        expenseTableView.reloadData()
    }
    
}



extension ExpenseViewController {
    
    @IBAction func addExpenseButtonTapped(_ sender: UIButton) {
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "AddExpenseViewController")
        navigationController?.pushViewController(vc, animated: true)
        
    }
    
}

extension ExpenseViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.expenses.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExpenseCell", for: indexPath) as! ExpenseCell
        
        let expense = viewModel.expenses[indexPath.row]
        
        cell.titleLabel.text = expense.title
        cell.amountLabel.text = CurrencyManager.shared.format(amountInUSD: expense.amount)
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        
        let dateString = formatter.string(from: expense.date)
        
        cell.dateLabel.text = dateString
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let expense = viewModel.expenses[indexPath.row]
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "AddExpenseViewController") as! AddExpenseViewController
        
        vc.expenseToEdit = expense
        vc.editingIndex = indexPath.row
        
        navigationController?.pushViewController(vc, animated: true)
        
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        
        if editingStyle == .delete {
            viewModel.deleteExpense(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
        
    }
    
}
