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
            VStack(spacing: 16) {
                
                Image(systemName: "bubble.left.and.bubble.right")
                    .font(.system(size: 40))
                    .foregroundStyle(.secondary)
                
                Text("AI Assistant")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text("AI-powered investigations and troubleshooting.")
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .navigationTitle("Assistant")
        }
    }
}

#Preview {
    AssistantView()
}
