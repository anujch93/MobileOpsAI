//
//  DashboardView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 01/12/26.
//

import SwiftUI

struct DashboardView: View {
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                Text("Welcome to MobileOps AI")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text("Your mobile incident and API debugging assistant.")
                    .foregroundStyle(.secondary)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Dashboard")
        }
    }
}

#Preview {
    DashboardView()
}
