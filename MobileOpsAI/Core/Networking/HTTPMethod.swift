//
//  HTTPMethod.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 08/12/26.
//

import Foundation

//This provides type-safe HTTP methods

enum HTTPMethod: String, Sendable {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"
}
