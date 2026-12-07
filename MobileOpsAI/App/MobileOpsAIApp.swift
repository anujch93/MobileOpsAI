//
//  MobileOpsAIApp.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 27/11/26.
//

import SwiftUI

@main
struct MobileOpsAIApp: App {
    
    @State private var container = AppContainer()
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(container.appCoordinator)
        }
    }
}
