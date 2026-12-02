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
            FeaturePlaceholderView(
                icon: "terminal",
                title: "API Debugger",
                message: "Execute REST APIs and inspect responses."
            )
            .navigationTitle("API Debugger")
        }
    }
}

#Preview {
    APIDebuggerView()
}
