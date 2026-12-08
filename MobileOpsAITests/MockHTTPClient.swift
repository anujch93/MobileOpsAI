//
//  MockHTTPClient.swift
//  MobileOpsAITests
//
//  Created by ANUJ KUMAR CHOUBEY on 08/12/26.
//

import Foundation
@testable import MobileOpsAI

struct MockHTTPClient: HTTPClient {
    
    private let responseData: Data
    
    init(responseData: Data) {
        self.responseData = responseData
    }
    
    func data(for request: URLRequest) async throws -> Data {
        responseData
    }
}
