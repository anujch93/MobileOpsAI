//
//  IncidentsView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 01/12/26.
//

import SwiftUI

struct IncidentsView: View {
    
    var body: some View {
        
        VStack(spacing: 20) {
            FeaturePlaceholderView(
                icon: "exclamationmark.triangle",
                title: "Incidents",
                message: "Review and investigate application incidents."
            )
            
            NavigationLink(
                "View Sample Incident",
                value: AppRoute.incidentDetail(UUID())
            )
            .buttonStyle(.borderedProminent)
        }
        .navigationTitle("Incidents")
    }
}

#Preview {
    NavigationStack{
        IncidentsView()
            .navigationDestination(for: AppRoute.self) { route in
                AppRouteDestinationView(route: route)
            }
    }
}
