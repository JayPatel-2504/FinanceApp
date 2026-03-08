//
//  DashboardViewController.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import UIKit

class DashboardViewController: UIViewController {
    
    @IBOutlet weak var totalExpenseLabel: UILabel!
    @IBOutlet weak var remainingBudgetLabel: UILabel!
    @IBOutlet weak var recentTransactionTableView: UITableView!
    @IBOutlet weak var recentTransactionTableHeight: NSLayoutConstraint!
    @IBOutlet weak var summaryTableView: UITableView!
    @IBOutlet weak var summaryTableHeight: NSLayoutConstraint!
    @IBOutlet weak var convertCurrenctButton: UIButton!
    
    
    private let viewModel = DashboardViewModel()
    private var recentExpenses: [Expense] = []
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    //MARK: - View Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        setupTableView()
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(currencyDidChange),
            name: .currencyDidChange,
            object: nil
        )
        
        updateCurrenctButtonTitle()
    }

    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setupData()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        setupTableViewHeight()
    }
    
}

//MARK: - UI and other setup
extension DashboardViewController {
    
    private func setupUI() {
        title = "Dashboard"
    }
    
    private func setupTableView() {
        
        recentTransactionTableView.delegate = self
        recentTransactionTableView.dataSource = self
        
        summaryTableView.delegate = self
        summaryTableView.dataSource = self
        
        recentTransactionTableView.register(UINib(nibName: "ExpenseCell", bundle: nil), forCellReuseIdentifier: "ExpenseCell")
        summaryTableView.register(UINib(nibName: "SummaryCell", bundle: nil), forCellReuseIdentifier: "SummaryCell")
        
        recentTransactionTableView.isScrollEnabled = false
        summaryTableView.isScrollEnabled = false
        
    }
    
    private func setupTableViewHeight() {
        
        recentTransactionTableView.layoutIfNeeded()
        summaryTableView.layoutIfNeeded()
        
        recentTransactionTableHeight.constant = recentTransactionTableView.contentSize.height
        summaryTableHeight.constant = summaryTableView.contentSize.height
        
    }
    
    private func setupData() {
        viewModel.loadData()
        recentExpenses = viewModel.recentTransactions()
        updateDashBoard()
    }
    
    private func updateDashBoard() {
        
        let totalExpense = viewModel.totalExpense()
        let remaining = viewModel.remainingBudget()
        
        totalExpenseLabel.text = CurrencyManager.shared.format(amountInUSD: totalExpense)
        remainingBudgetLabel.text = CurrencyManager.shared.format(amountInUSD: remaining)
        
        recentTransactionTableView.reloadData()
        summaryTableView.reloadData()
        setupTableViewHeight()
    }
    
    private func updateCurrenctButtonTitle() {
        let title: String
        switch CurrencyManager.shared.currentCurrency {
        case .usd:
            title = "Convert Currenct To INR"
        case .inr:
            title = "Show in USD"
        }
        convertCurrenctButton.setTitle(title, for: .normal)
    }
    
    
}

//MARK: - Objc Method
extension DashboardViewController {
    
    @objc private func currencyDidChange() {
        updateCurrenctButtonTitle()
        updateDashBoard()
    }
    
}

//MARK: - Button Action
extension DashboardViewController {
    
    @IBAction func convertCurrencyButtonTapped(_ sender: UIButton) {
        
        CurrencyManager.shared.toggleCurrency { [weak self] in
            guard let self = self else { return }
            self.updateDashBoard()
        }
        
    }
    
}

//MARK: - Tableview method
extension DashboardViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == recentTransactionTableView {
            return recentExpenses.count
        } else {
            return viewModel.budgets.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == recentTransactionTableView {
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "ExpenseCell", for: indexPath) as! ExpenseCell
            
            let expense = recentExpenses[indexPath.row]
            
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            
            let dateString = formatter.string(from: expense.date)
            
            cell.titleLabel.text = expense.title
            cell.amountLabel.text = CurrencyManager.shared.format(amountInUSD: expense.amount)
            cell.dateLabel.text = dateString
            
            return cell
        } else {
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "SummaryCell", for: indexPath) as! SummaryCell
            
            let budget = viewModel.budgets[indexPath.row]
            
            let spentAmount = CurrencyManager.shared.format(amountInUSD: viewModel.spentAmount(for: budget.category))
            let budgetAmount = CurrencyManager.shared.format(amountInUSD: budget.limit)
            
            cell.categoryLabel.text = "\(budget.category)"
            cell.amoutLabel.text = "\(spentAmount) - \(budgetAmount)"
            cell.leftAmountLabel.text = CurrencyManager.shared.format(amountInUSD: viewModel.remainingAmount(for: budget.category))
            
            return cell
        }
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == recentTransactionTableView {
            return 50
        } else {
            return 60
        }
    }
    
}
