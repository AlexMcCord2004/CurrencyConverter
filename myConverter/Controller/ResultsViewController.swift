//
//  ResultsViewController.swift
//  myConverter
//
//  Created by Alex McCord on 2/14/26.
//

import UIKit

final class ResultsViewController: UIViewController {

    @IBOutlet private weak var usdAmountLabel: UILabel!
    @IBOutlet private weak var resultsStackView: UIStackView!

    var usdAmount: Int = 0
    var selectedCurrencies: [ConverterModel.Currency] = []
    var model: ConverterModel!

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Results"
        render()
    }

    @IBAction private func backTapped(_ sender: UIButton) {
        if let nav = navigationController {
            nav.popViewController(animated: true)
        } else {
            dismiss(animated: true)
        }
    }

    private func render() {
        usdAmountLabel.text = "Amount in USD: \(usdAmount)"

        resultsStackView.arrangedSubviews.forEach { view in
            resultsStackView.removeArrangedSubview(view)
            view.removeFromSuperview()
        }

        for currency in selectedCurrencies {
            let converted = model.convert(usd: usdAmount, to: currency)

            let label = UILabel()
            label.numberOfLines = 0
            label.font = UIFont.systemFont(ofSize: 18)
            label.text = "\(currency.code): \(String(format: "%.2f", converted))"

            resultsStackView.addArrangedSubview(label)
        }
    }
}
