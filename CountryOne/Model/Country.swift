//
//  Country.swift
//  CountryOne
//
//  Created by Omkar Ranawade on 2/23/26.
//


struct Country: Decodable{
    var id: Int?
    let name: String?
    let region: String?
    let code: String?
    let capital: String?
}

enum APIConstants {
    static let countriesURL =
    "https://gist.githubusercontent.com/peymano-wmt/32dcb892b06648910ddd40406e37fdab/raw/db25946fd77c5873b0303b858e861ce724e0dcd0/countries.json"
}
