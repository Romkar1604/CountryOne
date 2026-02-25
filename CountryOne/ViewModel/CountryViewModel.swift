//
//  CountryViewModel.swift
//  CountryOne
//
//  Created by Omkar Ranawade on 2/23/26.
//


import Foundation
import Combine


final class CountryViewModel: ObservableObject {
    
    private let service: CountryServiceProtocol
    
    @Published var countries: [Country] = []
    @Published var filteredCountries: [Country] = []
    @Published var isSearching = false
    @Published var errorMessage: String = ""
    @Published var showError: Bool = false
    @Published var isloading: Bool = false
    @Published var searchText = "" {
        didSet { search(searchText) }
    }
    
    init(service: CountryServiceProtocol = CountryService()) {
        self.service = service
    }
    
    func loadCountries() async {
        
        isloading = true
        
        let result = await service.fetchCountries(nil)
        
        if case let .success(list) = result {
            self.countries = list
            isloading = false
            return
        }
        if case let .failure(error) = result {
            self.errorMessage = error.errorDescription
            self.showError = true
        }
        isloading = false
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
