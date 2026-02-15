//
//  ViewController.swift
//  myConverter
//
//  Created by Alex McCord on 2/14/26.
//

import UIKit

final class InputViewController: UIViewController {

    @IBOutlet private weak var usdTextField: UITextField!
    @IBOutlet private weak var errorLabel: UILabel!

    @IBOutlet private weak var currency1Switch: UISwitch!
    @IBOutlet private weak var currency2Switch: UISwitch!
    @IBOutlet private weak var currency3Switch: UISwitch!
    @IBOutlet private weak var currency4Switch: UISwitch!

    
    private let model = ConverterModel()

    
    override func viewDidLoad() {
        super.viewDidLoad()

        title = "CurrencyConverter"

        errorLabel.text = ""
        errorLabel.numberOfLines = 0

        usdTextField.keyboardType = .numberPad
        usdTextField.placeholder = "USD (integer)"
    }

    @IBAction private func convertTapped(_ sender: UIButton) {
        errorLabel.text = ""

        guard let text = usdTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              !text.isEmpty else {
            errorLabel.text = "Please enter an amount in USD."
            return
        }

        guard let usd = Int(text) else {
            errorLabel.text = "Invalid input. USD must be an INTEGER (no decimals)."
            return
        }

        if usd < 0 {
            errorLabel.text = "USD amount must be 0 or greater."
            return
        }

        var selected: [ConverterModel.Currency] = []

        // Map switches to the model's currencies by index
        if currency1Switch.isOn { selected.append(model.currencies[0]) }
        if currency2Switch.isOn { selected.append(model.currencies[1]) }
        if currency3Switch.isOn { selected.append(model.currencies[2]) }
        if currency4Switch.isOn { selected.append(model.currencies[3]) }

        guard !selected.isEmpty else {
            errorLabel.text = "Select at least one currency to convert."
            return
        }

        performSegue(withIdentifier: "showResults", sender: (usd, selected))
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "showResults",
              let resultsVC = segue.destination as? ResultsViewController,
              let payload = sender as? (Int, [ConverterModel.Currency]) else {
            return
        }

        resultsVC.usdAmount = payload.0
        resultsVC.selectedCurrencies = payload.1
        resultsVC.model = model
    }
}

