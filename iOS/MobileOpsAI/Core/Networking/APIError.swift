//
//  APIError.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 08/12/26.
//

import Foundation

//This provides centralized error handling.

enum APIError: Error, Sendable {
    case invalidURL
    case invalidResponse
    case httpStatus(Int)
    case decoding(String)
    case transport(String)
}

extension APIError: LocalizedError {
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "This API URL is invalid."
        case .invalidResponse:
            return "The server returned an invalid response."
        case .httpStatus(let code):
            return "The server returned HTTP status code \(code)."
        case .decoding(let message):
            return "Unable to decode the response: \(message)."
        case .transport(let message):
            return "Network error: \(message)."
        }
    }
    
}
