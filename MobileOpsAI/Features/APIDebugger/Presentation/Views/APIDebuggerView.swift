//
//  APIDebuggerView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 01/12/26.
//

import SwiftUI

struct APIDebuggerView: View {
    
    var body: some View {
        
        VStack(spacing: 20) {
            FeaturePlaceholderView(
                icon: "terminal",
                title: "API Debugger",
                message: "Execute REST APIs and inspect responses."
            )
            
            NavigationLink(
                "Create API Request",
                value: AppRoute.apiRequestDetail
            )
            .buttonStyle(.borderedProminent)
        }
        .navigationTitle("API Debugger")
    }
}

#Preview {
    NavigationStack {
        APIDebuggerView()
            .navigationDestination(for: AppRoute.self) { route in
                AppRouteDestinationView(route: route)
            }
    }
}
