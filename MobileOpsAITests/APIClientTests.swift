//
//  APIClientTests.swift
//  MobileOpsAITests
//
//  Created by ANUJ KUMAR CHOUBEY on 08/12/26.
//

import Foundation
import XCTest
@testable import MobileOpsAI

final class APIClientTests: XCTestCase {
    
    @MainActor
    func testAPIClientDecodesJSONResponse() async throws {
        
        let json = """
            {
                "userId": 1,
                "id": 1,
                "title": "Test post",
                "body": "Testing networking layer"
            }
            """
        //let mockData = Data(json.utf8)
        
        let mockResponse = HTTPResponse(
            data: Data(json.utf8),
            statusCode: 200,
            headers: ["Content-Type": "application/json"],
            duration: 0.15
        )
        
        let mockHTTPClient = MockHTTPClient(
            response: mockResponse
        )
        
        let request = APIRequest<TestPost>(
            path: "/post/1"
        )
        
        let apiClient = APIClient(
            configuration: APIConfiguration(baseURL: URL(string: "https://example.com")!),
            httpClient: mockHTTPClient
        )
        
        let response = try await apiClient.send(request)
        
        XCTAssertEqual(response.id, 1)
        XCTAssertEqual(response.userId, 1)
        XCTAssertEqual(response.title, "Test post")
    }
}

private struct TestPost: Decodable, Sendable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}
