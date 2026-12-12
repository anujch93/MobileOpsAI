//
//  RequestEditorView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 11/12/26.
//

import SwiftUI

struct RequestEditorView: View {
    
    @Bindable var viewModel: APIDebuggerViewModel
        
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // HTTP Method
            VStack(alignment: .leading, spacing: 8) {
                Text("HTP Method")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Picker(
                    "HtTP Method",
                    selection: $viewModel.selectedMethod
                ) {
                    ForEach(HTTPMethod.allCases) { method in
                        Text(method.rawValue)
                            .tag(method)
                    }
                }
                .pickerStyle(.segmented)
                .accessibilityIdentifier("apiDebugger.methodPicker")
            }
            
            // Endpoint URL
            VStack(alignment: .leading, spacing: 8) {
                Text("Request URL")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                
                TextField(
                    "Enter API URL",
                    text: $viewModel.requestURL
                )
                .textFieldStyle(.roundedBorder)
                .keyboardType(.URL)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .accessibilityIdentifier("apiDebuger.urlField")
            }
            
            // Request Hraders
            VStack(alignment: .leading, spacing: 8) {
                Text("Headers")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                
                TextEditor(text: $viewModel.requestHeaders)
                    .frame(minHeight: 65)
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(.gray.opacity(0.3))
                    }
                
                Text("Enter one header per line: Key: Value")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            //Request Body
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Request Body")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                
                TextEditor(text: $viewModel.requestBody)
                    .font(.system(.body, design: .monospaced))
                    .frame(minHeight: 140)
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(.gray.opacity(0.3))
                    }
            }
            .accessibilityIdentifier("apiDebugger.bodyField")
            
            // Send Button
            
            Button {
                Task {
                    await viewModel.sendRequest()
                }
            } label: {
                HStack {
                    if viewModel.isLoading {
                        ProgressView()
                            .tint(.white)
                    } else {
                        Image(systemName: "paperplane.fill")
                    }
                    
                    Text(viewModel.isLoading ? "Sending..." : "Send Request")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .foregroundStyle(.white)
                .background(Color.blue)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .disabled(viewModel.isLoading)
            .accessibilityIdentifier("apiDebugger.sendButton")
        }
    }
}
