//
//  APIError.swift
//  Movie_App
//
//  Created by user287788 on 3/8/26.
//

import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case decoding
    case networkError
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The URL is invalid"
        case .invalidResponse:
            return "The response is invalid"
        case .decoding:
            return "Failed to decode the response"
        case .networkError:
            return "A network error occurred"
        }
    }
}
