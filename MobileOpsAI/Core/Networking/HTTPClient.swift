//
//  HTTPClient.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 08/12/26.
//

import Foundation

//This is our networking abstraction.

/*
 This is dependency inversion.
 The higher-level API client depends on an abstraction rather than a concrete networking implementation.
 It also makes unit testing easier because we can provide a mock HTTP client.
 */

protocol HTTPClient: Sendable {
    func send(_ request: URLRequest) async throws -> HTTPResponse
}
