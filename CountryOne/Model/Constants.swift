//
//  Constants.swift
//  CountryOne
//
//  Created by Omkar Ranawade on 2/25/26.
//

import Foundation

enum CountryResult {
    case success([Country])
    case failure(APIerror)
}

enum APIerror: Error, LocalizedError{
    case invalidURL
    case networkError
    case decodingError
    case emptyData
    case unknown
    
    
    var errorDescription: String {
        switch self {
        case .invalidURL:
            return "Invalid URL: Try Again Later"
        case .networkError:
            return "Network Error: Check the Internet Connection"
        case .decodingError:
            return "Decoding Error: Failed to Decode Data"
        case .emptyData:
            return "Empty Data: No Data Found"
        case .unknown:
            return "Unknown Error"
        }
    }
}
