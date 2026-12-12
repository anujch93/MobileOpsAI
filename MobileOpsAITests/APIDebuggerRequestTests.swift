//
//  APIDebuggerRequestTests.swift
//  MobileOpsAITests
//
//  Created by ANUJ KUMAR CHOUBEY on 10/12/26.
//

import Foundation
import XCTest
@testable import MobileOpsAI

final class APIDebuggerRequestTests: XCTestCase {

    // MARK: - GET Request
    
    @MainActor
    func testURLParsingIndependently() throws {

        let urlString = "https://jsonplaceholder.typicode.com/posts/1"

        print("Original URL: [\(urlString)]")

        let components = URLComponents(string: urlString)

        print("Components: \(String(describing: components))")
        print("Scheme: \(String(describing: components?.scheme))")
        print("Host: \(String(describing: components?.host))")
        print("Parsed URL: \(String(describing: components?.url))")

        XCTAssertNotNil(components)
        XCTAssertEqual(components?.scheme, "https")
        XCTAssertEqual(components?.host, "jsonplaceholder.typicode.com")
        XCTAssertNotNil(components?.url)
    }

    @MainActor
    func testGETRequestConstruction() throws {

        let debuggerRequest = APIDebuggerRequest(
            method: .get,
            url: "https://jsonplaceholder.typicode.com/posts/1"
        )

        let request = try debuggerRequest.makeURLRequest()

        XCTAssertEqual(request.httpMethod, "GET")

        XCTAssertEqual(
            request.url?.absoluteString,
            "https://jsonplaceholder.typicode.com/posts/1"
        )

        XCTAssertNil(request.httpBody)
    }

    // MARK: - POST Request

    @MainActor
    func testPOSTRequestConstruction() throws {

        let body = """
        {
            "title": "Test post",
            "userId": 1
        }
        """

        let debuggerRequest = APIDebuggerRequest(
            method: .post,
            url: "https://jsonplaceholder.typicode.com/posts",
            body: body
        )

        let request = try debuggerRequest.makeURLRequest()

        XCTAssertEqual(request.httpMethod, "POST")

        XCTAssertNotNil(request.httpBody)

        XCTAssertEqual(
            request.value(forHTTPHeaderField: "Content-Type"),
            "application/json"
        )

        XCTAssertEqual(
            String(data: request.httpBody!, encoding: .utf8),
            body
        )
    }

    // MARK: - Invalid URL

    @MainActor
    func testInvalidURLThrowsError() {

        let debuggerRequest = APIDebuggerRequest(
            method: .get,
            url: "invalid-url"
        )

        XCTAssertThrowsError(
            try debuggerRequest.makeURLRequest()
        ) { error in

            XCTAssertTrue(error is APIError)
        }
    }

    // MARK: - Custom Headers

    @MainActor
    func testCustomHeadersAreIncluded() throws {

        let debuggerRequest = APIDebuggerRequest(
            method: .get,
            url: "https://example.com",
            headers: [
                "X-App-Name": "MobileOpsAI"
            ]
        )

        let request = try debuggerRequest.makeURLRequest()

        XCTAssertEqual(
            request.value(forHTTPHeaderField: "X-App-Name"),
            "MobileOpsAI"
        )
    }
}

