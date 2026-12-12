//
//  ResponseViewerView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 11/12/26.
//

import SwiftUI

// This screen displays both successful and unsuccessful HTTP responses. Transport failures, such as connectivity errors, are displayed separately.

struct ResponseViewerView: View {
    
    let viewModel: APIDebuggerViewModel
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 16) {
            Text("Response")
                .font(.headline)
            if viewModel.isLoading {
                
                ProgressView("Executing request...")
                    .frame(maxWidth: .infinity)
                    .padding()
            } else if let errorMessage = viewModel.errorMessage {
                
                VStack(alignment: .leading, spacing: 8) {
                    Label("Request Failed", systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(.red)
                    Text(errorMessage)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            } else if let response = viewModel.response {
                
                // Status and duration
                
                HStack {
                    Text("HTTP \(response.statusCode)")
                        .fontWeight(.semibold)
                        .foregroundStyle(
                            (200...299).contains(response.statusCode) ? .green : .red
                        )
                    
                    Spacer()
                    
                    Text(
                        String(format: "%.0f ms", response.duration*1000)
                    )
                    .font(.caption)
                    .foregroundStyle(.secondary)
                }
                
                // Response body
                
                VStack(alignment: .leading, spacing: 8) {
                    
                    Text("Response Body")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    
                    ScrollView(.horizontal) {
                        ScrollView {
                            Text(viewModel.responseBody)
                                .font(.system(.footnote, design: .monospaced))
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .textSelection(.enabled)
                                .padding()
                        }
                        
                    }
                    .frame(minWidth: 180, maxHeight: 300)
                    .background(Color.secondary.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                
                // Response Headers
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Response Headers")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    
                    ForEach(viewModel.responseHeaders.keys.sorted(), id: \.self) { key in
                        HStack(alignment: .top) {
                            Text(key)
                                .fontWeight(.medium)
                            Spacer()
                            Text(viewModel.responseHeaders[key] ?? "")
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.trailing)
                        }
                        .font(.caption)
                    }
                }
            } else {
                ContentUnavailableView(
                    "No Response",
                    systemImage: "network",
                    description: Text("Send an API request to inspect its response")
                )
            }
        }
    }
}
