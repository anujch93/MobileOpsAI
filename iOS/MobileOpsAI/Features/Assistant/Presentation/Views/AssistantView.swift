//
//  AssistantView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 01/12/26.
//

import SwiftUI

struct AssistantView: View {
    
    var body: some View {
        VStack(spacing: 20) {
            FeaturePlaceholderView(
                icon: "bubble.left.and.bubble.right",
                title: "AI Assistant",
                message: "AI-powered investigations and troubleshooting."
            )
            
            NavigationLink(
                "Start Investigation",
                value: AppRoute.assistantConversation
            )
            .buttonStyle(.borderedProminent)
        }
        .navigationTitle("Assistant")
    }
}

#Preview {
    NavigationStack {
        AssistantView()
            .navigationDestination(for: AppRoute.self) { route in
                AppRouteDestinationView(route: route)
            }
    }
}
