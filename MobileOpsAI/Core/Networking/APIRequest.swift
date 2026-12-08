//
//  APIRequest.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 08/12/26.
//

import Foundation

//This represents an API request.

struct APIRequest<Response: Decodable & Sendable>: Sendable {
    
    let path: String
    let method: HTTPMethod
    let queryParameters: [String: String]
    let headers: [String: String]
    let body: Data?
    
    init(
        path: String,
        method: HTTPMethod = .get,
        queryParameters: [String : String] = [:],
        headers: [String : String] = [:],
        body: Data? = nil
    ) {
        self.path = path
        self.method = method
        self.queryParameters = queryParameters
        self.headers = headers
        self.body = body
    }
}
