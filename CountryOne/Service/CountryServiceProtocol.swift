//
//  CountryServiceProtocol.swift
//  CountryOne
//
//  Created by Omkar Ranawade on 2/23/26.
//

import Foundation

protocol CountryServiceProtocol {
    func fetchCountries(_ request: String?) async -> CountryResult
}

class CountryService: CountryServiceProtocol {
    
    func fetchCountries(_ request: String?) async -> CountryResult {
        
        //to test progressview
        try? await Task.sleep(nanoseconds: 2_000_000_000)

        guard let url = URL(string: APIConstants.countriesURL) else {
            return .failure(.invalidURL)
        }
        
        do{
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let countries = try JSONDecoder().decode([Country].self, from: data)
            if countries.isEmpty{
                return .failure(.emptyData)
            }
            return .success(countries)
        }
        
        catch _ as URLError{
            return .failure(.networkError)
        }
        catch{
            return .failure(.decodingError)
        }
    }
}

