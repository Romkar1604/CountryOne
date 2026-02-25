//
//  ContentView.swift
//  CountryOne
//
//  Created by Omkar Ranawade on 2/23/26.
//

import SwiftUI

struct CountryListView: View {
    
    @StateObject private var viewModel = CountryViewModel()
    
    var body: some View {
       NavigationView {
           ZStack {
               // list
               List(Array(viewModel.listItems().enumerated()), id: \.offset) { index, country in
                   CountryRow(country: country)
               }
               .opacity(viewModel.isloading ? 0 : 1)

               
               // loading
               if viewModel.isloading {
                   VStack(spacing: 14) {
                       ProgressView()
                           .scaleEffect(1.6)
                           .progressViewStyle(CircularProgressViewStyle())
                       
                       Text("Loading data, please wait…")
                           .font(.headline)
                           .foregroundColor(.gray)
                   }
                   .padding()
                   .background(Color(.systemBackground).opacity(0.9))
                   .cornerRadius(12)
                   
               }
           }
           .navigationTitle("Country List")
               
            //searchbar
           .searchable(text: $viewModel.searchText, prompt: "Search by name or capital")
            
           .task {
               await viewModel.loadCountries()
           }
               
            //alert
           .alert("Error", isPresented: $viewModel.showError) {
               Button("OK", role: .cancel) { }
           } message: {
               Text(viewModel.errorMessage)
           }
        }
    }
}

#Preview {
    CountryListView()
}
