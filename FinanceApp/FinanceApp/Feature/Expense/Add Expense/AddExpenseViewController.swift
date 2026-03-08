//
//  AddExpenseViewController.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import UIKit

class AddExpenseViewController: UIViewController {
    
    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var amountTextField: UITextField!
    @IBOutlet weak var categoryTextField: UITextField!
    @IBOutlet weak var dateTextField: UITextField!
    @IBOutlet weak var recurringTextField: UITextField!
    @IBOutlet weak var saveButton: UIButton!
    
    
    private let viewModel = AddExpenseViewModel()
    let categoryPicker = UIPickerView()
    let datePicker = UIDatePicker()
    let recurringPicker = UIPickerView()
    
    var expenseToEdit: Expense?
    var editingIndex: Int?

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        setupUI()
        setupCategoryPicker()
        setupDatePicker()
        setupRecurringPicker()
        
        if let expense = expenseToEdit {
            populateExpense(expense: expense)
        }
        
    }
    

}

extension AddExpenseViewController {
    
    private func setupUI() {
        title = "Add Expense"
        amountTextField.keyboardType = .decimalPad
    }
    
    private func setupCategoryPicker() {
        
        categoryPicker.delegate = self
        categoryPicker.delegate = self
        
        categoryTextField.inputView = categoryPicker
        
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        
        let doneButton = UIBarButtonItem(
            title: "Done",
            style: .plain,
            target: self,
            action: #selector(categoryDoneButtonTapped)
        )
        
        toolbar.setItems([doneButton], animated: true)
        
        categoryTextField.inputAccessoryView = toolbar
    }
    
    private func setupDatePicker() {
        
        datePicker.datePickerMode = .date
        
        dateTextField.inputView = datePicker
        
        datePicker.addTarget(self, action: #selector(dateChanged), for: .valueChanged)
        
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        
        let doneButton = UIBarButtonItem(
            title: "Done",
            style: .plain,
            target: self,
            action: #selector(dateDoneButtonTapped)
        )
        
        toolbar.setItems([doneButton], animated: true)
        
        dateTextField.inputAccessoryView = toolbar
        
    }
    
    
    private func setupRecurringPicker() {
        
        recurringPicker.delegate = self
        recurringPicker.delegate = self
        
        recurringTextField.inputView = recurringPicker
        
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        
        let doneButton = UIBarButtonItem(
            title: "Done",
            style: .plain,
            target: self,
            action: #selector(recurringDoneButtonTapped)
        )
        
        toolbar.setItems([doneButton], animated: true)
        
        recurringTextField.inputAccessoryView = toolbar
    }
    
    private func populateExpense(expense: Expense) {
        
        titleTextField.text = expense.title
        amountTextField.text = "\(expense.amount)"
        categoryTextField.text = expense.category
        recurringTextField.text = expense.category
        
        datePicker.date = expense.date
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        dateTextField.text = formatter.string(from: expense.date)
        
    }
    
    private func showAlert() {
        
        let alert = UIAlertController(
            title: "Invalid Input",
            message: "Please enter category and budget amount",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        
        present(alert, animated: true)
    }
    
}

extension AddExpenseViewController {
    
    @IBAction func saveButtonTapped(_ sender: UIButton) {
        
        viewModel.title = titleTextField.text ?? ""
        viewModel.amount = amountTextField.text ?? ""
        viewModel.category = categoryTextField.text ?? ""
        viewModel.recurring = recurringTextField.text ?? ""
        
        viewModel.date = datePicker.date
        
        guard let expense = viewModel.createExpanse() else {
            showAlert()
            return
        }
        
        viewModel.saveExpense(expense, editingIndex: editingIndex)
        
        navigationController?.popViewController(animated: true)
        
    }
    
}

extension AddExpenseViewController {
    
    @objc private func categoryDoneButtonTapped() {
        
        let selectedRow = categoryPicker.selectedRow(inComponent: 0)
        categoryTextField.text = viewModel.categories[selectedRow]
        
        view.endEditing(true)
    }
    
    @objc func dateChanged() {
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        
        dateTextField.text = formatter.string(from: datePicker.date)
        
    }
    
    @objc func dateDoneButtonTapped() {
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        
        dateTextField.text = formatter.string(from: datePicker.date)
        
        viewModel.date = datePicker.date
        
        view.endEditing(true)
    }
    
    @objc private func recurringDoneButtonTapped() {
        
        let selectedRow = recurringPicker.selectedRow(inComponent: 0)
        recurringTextField.text = viewModel.recurringOptions[selectedRow]
        
        view.endEditing(true)
    }
    
}

extension AddExpenseViewController: UIPickerViewDelegate, UIPickerViewDataSource {
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView == categoryPicker {
            return viewModel.categories.count
        }
        
        return viewModel.recurringOptions.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if pickerView == categoryPicker {
            return viewModel.categories[row]
        }
        
        return viewModel.recurringOptions[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView == categoryPicker {
            categoryTextField.text = viewModel.categories[row]
        } else {
            recurringTextField.text = viewModel.recurringOptions[row]
        }
    }
    
}
