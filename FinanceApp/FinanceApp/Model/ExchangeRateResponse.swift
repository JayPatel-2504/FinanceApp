//
//  ExchangeRateResponse.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import Foundation

struct ExchangeRateResponse: Codable {
    
    let result: String
    let baseCode: String
    let conversionRates: [String: Double]
    
    enum CodingKeys: String, CodingKey {
        case result
        case baseCode = "base_code"
        case conversionRates = "conversion_rates"
    }
    
}
