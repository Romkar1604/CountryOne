//
//  CountryRow.swift
//  CountryOne
//
//  Created by Omkar Ranawade on 2/24/26.
//

import SwiftUI

struct CountryRow: View {
    
    let country: Country
    
    var flagURL: String {
        if let code = country.code, !code.isEmpty {
            return "https://flagsapi.com/\(code)/flat/64.png"
        }
        return ""
    }
    
    var body: some View {
        HStack(spacing: 12) {
            
            AsyncImage(url: URL(string: flagURL)) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 28)
                    .cornerRadius(6)
            } placeholder: {
                Image(systemName: "photo")
                    .frame(width: 40, height: 28)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("\(country.name ?? "Unknown"), \(country.region ?? "N/A") Code: \(country.code ?? "")")
                    .font(.headline)
                Text("Capital: \(country.capital ?? "N/A")")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
        }
        .padding(.vertical, 6)
    }
}


#Preview {
    CountryRow( country: Country(name: "Afghanistan", region: "AS", code: "AF", capital: "Kabul"
        )
    )
}
