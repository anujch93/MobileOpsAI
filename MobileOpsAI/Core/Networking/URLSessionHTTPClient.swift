//
//  URLSessionHTTPClient.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 08/12/26.
//

import Foundation

//This implements the actual HTTP communication.

struct URLSessionHTTPClient: HTTPClient {
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func send(_ request: URLRequest) async throws -> HTTPResponse {
        let startTime = Date()
        
        do {
            let (data, response) = try await session.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw APIError.invalidResponse
            }
            
            let duration = Date().timeIntervalSince(startTime)
            
            let headers = httpResponse.allHeaderFields.reduce(
                into: [String: String]()
            ) { result, entry in
                result[String(describing: entry.key)] = String(describing: entry.value)
            }
            
            return HTTPResponse(
                data: data,
                statusCode: httpResponse.statusCode,
                headers: headers,
                duration: duration
            )
            
        } catch let error as APIError {
            throw error
            
        } catch {
            throw APIError.transport(error.localizedDescription)
        }
    }
}
