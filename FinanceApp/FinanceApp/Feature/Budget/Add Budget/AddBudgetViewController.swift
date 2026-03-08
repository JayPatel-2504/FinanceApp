//
//  AddBudgetViewController.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import UIKit

class AddBudgetViewController: UIViewController {
    
    @IBOutlet weak var categoryTextField: UITextField!
    @IBOutlet weak var budgetLimitTextField: UITextField!
    @IBOutlet weak var saveBudgetButton: UIButton!
    
    private let viewModel = AddBudgetViewModel()
    let categoryPicker = UIPickerView()

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        setupUI()
        setupCategoryPicker()
    }

}

extension AddBudgetViewController {
    
    private func setupUI() {
        title = "Add Budget"
        budgetLimitTextField.keyboardType = .decimalPad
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

extension AddBudgetViewController {
    
    @IBAction func saveBudgetButtonTapped(_ sender: UIButton) {
        
        viewModel.category = categoryTextField.text ?? ""
        viewModel.budgetLimit = budgetLimitTextField.text ?? ""
        
        guard let budget = viewModel.createBudget() else {
            showAlert()
            return
        }
        
        viewModel.saveBudget(budget: budget)
        
        navigationController?.popViewController(animated: true)
    }
    
}

extension AddBudgetViewController {
    
    @objc private func categoryDoneButtonTapped() {
        
        let selectedRow = categoryPicker.selectedRow(inComponent: 0)
        categoryTextField.text = viewModel.categories[selectedRow]
        
        view.endEditing(true)
    }
    
}

extension AddBudgetViewController: UIPickerViewDelegate, UIPickerViewDataSource {
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return viewModel.categories.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return viewModel.categories[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        categoryTextField.text = viewModel.categories[row]
    }
    
}
