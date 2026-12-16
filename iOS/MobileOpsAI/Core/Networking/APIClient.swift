//
//  APIClient.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 08/12/26.
//

import Foundation

//This is the main entry point for our application networking layer.

struct APIClient: Sendable {
    
    private let configuration: APIConfiguration
    private let httpClient: any HTTPClient
    
    init(
        configuration: APIConfiguration,
        httpClient: any HTTPClient
    ){
        self.configuration = configuration
        self.httpClient = httpClient
    }
    
    // MARK:- Typed API Request
    
    func send<Response: Decodable & Sendable>(
        _ apiRequest: APIRequest<Response>
    ) async throws -> Response {
        
        let urlRequest = try makeURLRequest(from: apiRequest)
        let response = try await httpClient.send(urlRequest)
        
        guard (200...299).contains(response.statusCode) else {
            throw APIError.httpStatus(response.statusCode)
        }
                
        do {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(Response.self, from: response.data)
        } catch {
            throw APIError.decoding(error.localizedDescription)
        }
    }
    
    // MARK:- Raw API Request
    
    func executeRaw(_ request: URLRequest) async throws -> HTTPResponse {
        try await httpClient.send(request)
    }
    
    // MARK:- Request Builder
    
    private func makeURLRequest<Response>(
        from apiRequest: APIRequest<Response>
    ) throws -> URLRequest {
        
        let normalizePath = apiRequest.path.hasPrefix("/")
        ? String(apiRequest.path.dropFirst())
        : apiRequest.path
        
        let endpointURL = configuration.baseURL
            .appending(path: normalizePath)
        
        guard var components = URLComponents(
            url: endpointURL,
            resolvingAgainstBaseURL: false
        ) else {
            throw APIError.invalidURL
        }
        
        if !apiRequest.queryParameters.isEmpty {
            components.queryItems = apiRequest.queryParameters
                .sorted { $0.key < $1.key }
                .map {
                    URLQueryItem(name: $0.key, value: $0.value)
                }
        }
        
        guard let url = components.url else {
            throw APIError.invalidURL
        }
        
        var request = URLRequest(
            url: url,
            timeoutInterval: configuration.timeoutInterval
        )
        
        request.httpMethod = apiRequest.method.rawValue
        request.httpBody = apiRequest.body
        
        request.setValue(
            "application/json",
            forHTTPHeaderField: "Accept"
        )
        
        if apiRequest.body != nil {
            request.setValue(
                "application/json",
                forHTTPHeaderField: "Content-Type"
            )
        }
        
        for (key, value) in apiRequest.headers {
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        return request
    }
}
