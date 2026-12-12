//
//  MockHTTPClient.swift
//  MobileOpsAITests
//
//  Created by ANUJ KUMAR CHOUBEY on 08/12/26.
//

import Foundation
@testable import MobileOpsAI

struct MockHTTPClient: HTTPClient {
    
    private let response: HTTPResponse
    
    init(response: HTTPResponse) {
        self.response = response
    }
    
    func send(_ request: URLRequest) async throws -> HTTPResponse {
        return response
    }
}
