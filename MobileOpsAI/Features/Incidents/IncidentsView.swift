//
//  IncidentsView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 01/12/26.
//

import SwiftUI

struct IncidentsView: View {
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                
                Image(systemName: "exclamationmark.triangle")
                    .font(.system(size: 40))
                    .foregroundStyle(.secondary)
                
                Text("Incident")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text("Review and investigate application incidents.")
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .navigationTitle("Incidents")
        }
    }
}

#Preview {
    IncidentsView()
}
