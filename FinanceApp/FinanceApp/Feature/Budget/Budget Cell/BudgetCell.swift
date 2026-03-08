//
//  BudgetCell.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import UIKit

class BudgetCell: UITableViewCell {
    
    @IBOutlet weak var categoryLable: UILabel!
    @IBOutlet weak var budgetAmountLable: UILabel!
    @IBOutlet weak var spentAmountLable: UILabel!
    @IBOutlet weak var remainingAmountLable: UILabel!
    @IBOutlet weak var warningLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
