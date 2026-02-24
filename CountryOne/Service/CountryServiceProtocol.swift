//
//  CountryServiceProtocol.swift
//  CountryOne
//
//  Created by Omkar Ranawade on 2/23/26.
//


import Foundation

protocol CountryServiceProtocol {
    func fetchCountries() async throws -> [Country]
}

class CountryService: CountryServiceProtocol {
    func fetchCountries() async throws -> [Country] {
        guard let url = URL(string: APIConstants.countriesURL) else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([Country].self, from: data)
    }
}

