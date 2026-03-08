//
//  CurrencyManager.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import Foundation

enum CurrencyType: String {
    case usd = "USD"
    case inr = "INR"
}

final class CurrencyManager {
    
    static let shared = CurrencyManager()
    
    private let apiService: APIServiceProtocol
    
    private(set) var currentCurrency: CurrencyType = .usd {
        didSet{
            NotificationCenter.default.post(name: .currencyDidChange, object: nil)
        }
    }
    
    private(set) var usdToInrRate: Double = 1.0
    
    private init(apiService: APIServiceProtocol = APIService()) {
        self.apiService = apiService
    }
    
    func toggleCurrency(complition: @escaping () -> Void) {
        
        switch currentCurrency {
        case .usd:
            fetchExchangeRateIfNeeded { [weak self] success in
                guard let self = self else {return}
                if success {
                    self.currentCurrency = .inr
                }
                complition()
            }
        case .inr:
            currentCurrency = .usd
            complition()
        }
        
    }
    
    private func fetchExchangeRateIfNeeded(complition: @escaping (Bool) -> Void) {
        
        if usdToInrRate != 1.0 {
            complition(true)
            return
        }
        
        apiService.fetchRates(base: "USD") { [weak self] result in
            
            guard let self = self else {
                complition(false)
                return
            }
            
            switch result {
                
            case .success(let response):
                if let rate = response.conversionRates["INR"] {
                    self.usdToInrRate = rate
                    complition(true)
                } else {
                    complition(false)
                }
                
            case .failure:
                complition(false)
                
            }
            
        }
        
    }
    
    func convert(amountInUSD: Double) -> Double {
        
        switch currentCurrency {
        case .usd:
            return amountInUSD
        case .inr:
            return amountInUSD * usdToInrRate
        }
        
    }
    
    func format(amountInUSD: Double) -> String {
        
        let value = convert(amountInUSD: amountInUSD)
        
        switch currentCurrency {
        case .usd:
            return String(format: "$ %.2f", value)
        case .inr:
            return String(format: "₹ %.2f", value)
        }
        
    }
    
    
}

extension Notification.Name {
    static let currencyDidChange = Notification.Name("CurrencyDidChangeNotification")
}
