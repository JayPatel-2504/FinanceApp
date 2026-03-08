//
//  APIService.swift
//  FinanceApp
//
//  Created by SP on 08/03/26.
//

import Foundation

protocol APIServiceProtocol {
    func fetchRates(base: String, complition: @escaping (Result<ExchangeRateResponse, Error>) -> Void)
}

class APIService: APIServiceProtocol {
    
    func fetchRates(base: String, complition: @escaping (Result<ExchangeRateResponse, any Error>) -> Void) {
        
        let urlString = Constant.exchangeRateBaseURL + Constant.exchangeRateAPIKey + "/latest/" + base
        
        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            DispatchQueue.main.async {
                
                if let error = error {
                    complition(.failure(error))
                    return
                }
                
                guard let data = data else { return }
                
                
                do {
                    let result = try JSONDecoder().decode(ExchangeRateResponse.self, from: data)
                    complition(.success(result))
                } catch {
                    complition(.failure(error))
                }
                
            }
            
        }.resume()
        
    }
    
}
