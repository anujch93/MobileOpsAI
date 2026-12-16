//
//  APIDebuggerRequest.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 10/12/26.
//

import Foundation

struct APIDebuggerRequest {

    let method: HTTPMethod
    let url: String
    let headers: [String: String]
    let body: String

    init(
        method: HTTPMethod,
        url: String,
        headers: [String: String] = [:],
        body: String = ""
    ) {
        self.method = method
        self.url = url
        self.headers = headers
        self.body = body
    }

    func makeURLRequest(
        timeoutInterval: TimeInterval = 30
    ) throws -> URLRequest {

        let trimmedURL = url.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard let parsedURL = URL(string: trimmedURL),
              let scheme = parsedURL.scheme?.lowercased(),
              scheme == "https" || scheme == "http",
              let host = parsedURL.host,
              !host.isEmpty else {

            print("Invalid URL received: [\(trimmedURL)]")
            throw APIError.invalidURL
        }

        var request = URLRequest(
            url: parsedURL,
            timeoutInterval: timeoutInterval
        )

        request.httpMethod = method.rawValue

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Accept"
        )

        let trimmedBody = body.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        if !trimmedBody.isEmpty {
            request.httpBody = Data(trimmedBody.utf8)

            request.setValue(
                "application/json",
                forHTTPHeaderField: "Content-Type"
            )
        }

        for (key, value) in headers {
            request.setValue(
                value,
                forHTTPHeaderField: key
            )
        }

        return request
    }
}
