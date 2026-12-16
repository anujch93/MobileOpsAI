//
//  APIDebuggerView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 01/12/26.
//

import SwiftUI

struct APIDebuggerView: View {
    
    @State private var viewModel: APIDebuggerViewModel
    
    init(apiClient: APIClient) {
        _viewModel = State(
            initialValue: APIDebuggerViewModel(
                apiClient: apiClient
            )
        )
    }
    
    var body: some View {
        
        ScrollView {
            
            VStack(alignment: .leading, spacing: 24) {
                // Request Section
                
                VStack(alignment: .leading, spacing: 12) {
                    
                    Text("Request")
                        .font(.title3)
                        .fontWeight(.bold)
                    
                    RequestEditorView(viewModel: viewModel)
                }
                
                Divider()
                
                // Response Section
                
                ResponseViewerView(viewModel: viewModel)
                
            }
            .padding()
        }
        .navigationTitle("API Debugger")
        .navigationBarTitleDisplayMode(.inline)
    }
}

