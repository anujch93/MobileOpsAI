//
//  APIDebuggerViewModel.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 11/12/26.
//

import Foundation
import Observation

@MainActor
@Observable

final class APIDebuggerViewModel {
    
    // MARK: - Dependencies
    
    private let apiClient: APIClient
    
    // MARK: - Request Properties
    
    var selectedMethod: HTTPMethod = .get
    var requestURL: String = "https://jsonplaceholder.typicode.com/posts/1"
    var requestBody: String = ""
    var requestHeaders: String = ""
    
    // MARK: - Response Properties
    
    private(set) var isLoading = false
    private(set) var response: HTTPResponse?
    private(set) var responseBody = ""
    private(set) var responseHeaders: [String: String] = [:]
    private(set) var errorMessage: String?
    private(set) var hasExecutedRequest = false
    
    // MARK: - Initilizer
    
    init(apiClient: APIClient) {
        self.apiClient = apiClient
    }
    
    // MARK: - Request Execution
    
    func sendRequest() async {
        guard !isLoading else {
            return
        }
        
        isLoading = true
        response = nil
        responseBody = ""
        responseHeaders = [:]
        errorMessage = nil
        hasExecutedRequest = true
        
        defer {
            isLoading = false
        }
        
        do {
            let debuggerRequest = APIDebuggerRequest(
                method: selectedMethod,
                url: requestURL,
                headers: parseHeaders(),
                body: requestBody
            )
            
            let urlRequest = try debuggerRequest.makeURLRequest()
            
            let result = try await apiClient.executeRaw(urlRequest)
            
            response = result
            responseHeaders = result.headers
            responseBody = formattedResponseBody(result.data)
            
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    // MARK: - Header Parsing
    
    private func parseHeaders() -> [String: String] {
        var headers: [String: String] = [:]
        let lines = requestHeaders.components(separatedBy: .newlines)
        
        for line in lines {
            
            let parts = line.split(
                separator: ":",
                maxSplits: 1
            )
            
            guard parts.count == 2 else {
                continue
            }
            
            let key = parts[0].trimmingCharacters(in: .whitespaces)
            
            let value = parts[1].trimmingCharacters(in: .whitespaces)
            
            guard !key.isEmpty else {
                continue
            }
            
            headers[key] = value
        }
        return headers
    }
    
    // MARK: - Response Formatting
    
    private func formattedResponseBody(_ data: Data) -> String {
        
        guard !data.isEmpty else {
            return "No response body"
        }
        
        do {
            let jsonObject = try JSONSerialization.jsonObject(
                with: data,
                options: [.fragmentsAllowed]
            )
            
            let formattedData = try JSONSerialization.data(
                withJSONObject: jsonObject,
                options: [.prettyPrinted, .sortedKeys, .fragmentsAllowed]
            )
            return String(data: formattedData, encoding: .utf8) ?? "Unable to display response"
            
        } catch {
            return String(data: data, encoding: .utf8) ?? "Unable to decode response."
        }
    }
}
