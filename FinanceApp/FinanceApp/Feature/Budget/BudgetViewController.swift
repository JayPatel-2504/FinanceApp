//
//  BudgetViewController.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import UIKit

class BudgetViewController: UIViewController {
    
    @IBOutlet weak var addBudgetButton: UIButton!
    @IBOutlet weak var budgetTableView: UITableView!
    
    private let viewModel = BudgetViewModel()
    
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
        
        setupData()
    }

}

extension BudgetViewController {
    
    private func setupUI() {
        title = "Budget"
    }
    
    private func setupTableView() {
        
        budgetTableView.delegate = self
        budgetTableView.dataSource = self
        
        budgetTableView.register(UINib(nibName: "BudgetCell", bundle: nil), forCellReuseIdentifier: "BudgetCell")
        
    }
    
    private func setupData() {
        
        viewModel.loadData()
        budgetTableView.reloadData()
        
    }
    
}


extension BudgetViewController {
    
    @IBAction func addBudgetButtonTapped(_ sender: UIButton) {
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "AddBudgetViewController")
        navigationController?.pushViewController(vc, animated: true)
        
    }
    
}

extension BudgetViewController {
    
    @objc private func currencyDidChange() {
        budgetTableView.reloadData()
    }
    
}


extension BudgetViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.budgets.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "BudgetCell", for: indexPath) as! BudgetCell
        
        let budget = viewModel.budgets[indexPath.row]
        let spent = viewModel.spentAmount(for: budget.category)
        let remaining = viewModel.remainingBudget(for: budget.category)
        
        cell.categoryLable.text = budget.category
        cell.budgetAmountLable.text = "Budget \(CurrencyManager.shared.format(amountInUSD: budget.limit))"
        cell.spentAmountLable.text = "Spent \(CurrencyManager.shared.format(amountInUSD: spent))"
        cell.remainingAmountLable.text = "Remaining \(CurrencyManager.shared.format(amountInUSD: remaining))"
        
        if let warningMessage = viewModel.warningText(for: budget) {
            cell.warningLabel.isHidden = false
            cell.warningLabel.text = warningMessage
        } else {
            cell.warningLabel.isHidden = true
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
    
    
}
