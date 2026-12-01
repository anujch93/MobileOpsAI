//
//  APIDebuggerView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 01/12/26.
//

import SwiftUI

struct APIDebuggerView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "terminal")
                    .font(.system(size: 40))
                    .foregroundStyle(.secondary)
                
                Text("API Debugger")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text("Execute REST APIs and inspect responses.")
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .navigationTitle("API Debugger")
        }
    }
}

#Preview {
    APIDebuggerView()
}
