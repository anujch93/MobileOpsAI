//
//  AssistantView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 01/12/26.
//

import SwiftUI

struct AssistantView: View {
    
    var body: some View {
        NavigationStack {
            FeaturePlaceholderView(
                icon: "bubble.left.and.bubble.right",
                title: "AI Assistant",
                message: "AI-powered investigations and troubleshooting."
            )
            .navigationTitle("Assistant")
        }
    }
}

#Preview {
    AssistantView()
}
