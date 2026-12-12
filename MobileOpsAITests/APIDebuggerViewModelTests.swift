//
//  APIDebuggerViewModelTests.swift
//  MobileOpsAITests
//
//  Created by ANUJ KUMAR CHOUBEY on 13/12/26.
//

import Foundation
import XCTest
@testable import MobileOpsAI

final class APIDebuggerViewModelTests: XCTestCase {
    
    @MainActor
    func testSuccessfulRequestDisplaysResponse() async {
        
        let responseData = Data(
            """
            {
                "userId": 1,
                "id": 1,
                "title": "Test post",
                "body": "MobileOps AI test"
            }
            """.utf8
        )
        
        let mockResonse = HTTPResponse(
            data: responseData,
            statusCode: 200,
            headers: [
                "Content-Type": "application/json"
            ],
            duration: 0.15
        )
        
        let mockHTTPClient = MockHTTPClient(response: mockResonse)
        
        let apiClient = APIClient(
            configuration: .development,
            httpClient: mockHTTPClient
        )
        
        let viewModel = APIDebuggerViewModel(apiClient: apiClient)
        
        await viewModel.sendRequest()
        
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.errorMessage)
        
        XCTAssertEqual(viewModel.response?.statusCode, 200)
        
        XCTAssertTrue(viewModel.hasExecutedRequest)
    }
    
    @MainActor
    func testInvalidURLDisplaysError() async {
        
        let mockResponse = HTTPResponse(
            data: Data(),
            statusCode: 200,
            headers: [:],
            duration: 0
        )
        
        let mockHTTPClient = MockHTTPClient(response: mockResponse)
        
        let apiClient = APIClient(
            configuration: .development,
            httpClient: mockHTTPClient
        )
        
        let viewModel = APIDebuggerViewModel(apiClient: apiClient)
        
        viewModel.requestURL = "invalid-url"
        
        await viewModel.sendRequest()
        
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertNil(viewModel.response)
        XCTAssertFalse(viewModel.isLoading)
    }
    
    @MainActor
    func testNonSuccessHTTPStatusIsDisplayed() async {
        let mockResponse = HTTPResponse(
            data: Data(
                """
                {"message": "Post not found"}
                """.utf8
                ),
            statusCode: 404,
            headers: [:],
            duration: 0.2
        )
            
        let mockHTTPClient = MockHTTPClient(response: mockResponse)
        
        let apiClient = APIClient(configuration: .development, httpClient: mockHTTPClient)
        
        let viewModel = APIDebuggerViewModel(apiClient: apiClient)
        
        await viewModel.sendRequest()
        
        XCTAssertEqual(viewModel.response?.statusCode, 404)
        
        XCTAssertNil(viewModel.errorMessage)
        
        XCTAssertTrue(viewModel.responseBody.contains("Post not found"))
    }
}
