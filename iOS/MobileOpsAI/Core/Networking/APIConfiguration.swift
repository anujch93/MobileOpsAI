//
//  APIConfiguration.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 08/12/26.
//

import Foundation

/// This defines the configuration required to communicate with an API.

struct APIConfiguration: Sendable {
    let baseURL: URL
    let timeoutInterval: TimeInterval
    
    init(baseURL: URL, timeoutInterval: TimeInterval = 30) {
        self.baseURL = baseURL
        self.timeoutInterval = timeoutInterval
    }
    
    //Env - Development
    static let development = APIConfiguration(baseURL: URL(string: "https://jsonplaceholder.typicode.com")!)
    
    //Env - Staging
    
    //Env - Production
}
