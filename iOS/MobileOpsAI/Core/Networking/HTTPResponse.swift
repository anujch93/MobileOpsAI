//
//  HTTPResponse.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 09/12/26.
//

import Foundation

/*
 This model captures:
 - data: Raw response body.
 - statusCode: HTTP status, such as 200, 400, or 500.
 - headers: Response headers.
 - duration: Time taken to receive the response.
 */

struct HTTPResponse: Sendable {
    let data: Data
    let statusCode: Int
    let headers: [String: String]
    let duration: TimeInterval
}
