//
//  ContentView.swift
//  CountryOne
//
//  Created by Omkar Ranawade on 2/23/26.
//

import SwiftUI

struct CountryListView: View {
    
    @StateObject private var vm = CountryViewModel()
    
    var body: some View {
        NavigationView {
            List(Array(vm.listItems().enumerated()), id: \.offset) { index, country in
                CountryRow(country: country)
            }
            .refreshable {
                await vm.loadCountries()
            }
            .navigationTitle("Country List")
            .searchable(text: $vm.searchText, prompt: "Search by name or capital")
            .task {
                await vm.loadCountries()
            }
        }
    }
}

#Preview {
    CountryListView()
}
