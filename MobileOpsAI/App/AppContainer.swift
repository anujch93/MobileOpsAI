//
//  AppContainer.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 07/12/26.
//

import Foundation

@MainActor
final class AppContainer {
    
    let appCoordinator: AppCoordinator
    let apiClient: APIClient
    
    init() {
        self.appCoordinator = AppCoordinator()
        apiClient = APIClient(
            configuration: .development,
            httpClient: URLSessionHTTPClient()
        )
    }
}
