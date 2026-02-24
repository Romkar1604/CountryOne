//
//  CountryViewModel.swift
//  CountryOne
//
//  Created by Omkar Ranawade on 2/23/26.
//


import Foundation
internal import Combine

@MainActor
final class CountryViewModel: ObservableObject {
    
    private let service: CountryServiceProtocol
    
    @Published var countries: [Country] = []
    @Published var filteredCountries: [Country] = []
    @Published var isSearching = false
    @Published var searchText = "" {
        didSet { search(searchText) }
    }
    
    init(service: CountryServiceProtocol = CountryService()) {
        self.service = service
    }
    
    func loadCountries() async {
        do {
            countries = try await service.fetchCountries()
        } catch {
            print("Failed loading:", error)
        }
    }
    
    func search(_ text: String) {
        guard !text.isEmpty else {
            isSearching = false
            filteredCountries = []
            return
        }
        
        isSearching = true
        let lower = text.lowercased()
        
        filteredCountries = countries.filter { country in
            let nameMatch = country.name?.lowercased().contains(lower) ?? false
            let capitalMatch = country.capital?.lowercased().contains(lower) ?? false
            return nameMatch || capitalMatch
        }
    }
    
    func listItems() -> [Country] {
        isSearching ? filteredCountries : countries
    }
}
