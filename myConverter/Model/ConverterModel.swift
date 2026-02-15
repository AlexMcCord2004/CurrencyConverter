//
//  Untitled.swift
//  myConverter
//
//  Created by Alex McCord on 2/14/26.
//

import Foundation

struct ConverterModel {

    struct Currency: Hashable {
        let code: String
        let name: String
        let ratePerUSD: Double
    }

    let currencies: [Currency] = [
        Currency(code: "EUR", name: "Euro", ratePerUSD: 0.92),
        Currency(code: "GBP", name: "British Pound", ratePerUSD: 0.79),
        Currency(code: "JPY", name: "Japanese Yen", ratePerUSD: 146.50),
        Currency(code: "CAD", name: "Canadian Dollar", ratePerUSD: 1.35)
    ]

    func convert(usd: Int, to currency: Currency) -> Double {
        return Double(usd) * currency.ratePerUSD
    }
}
