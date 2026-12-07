//
//  AppRouteDestinationView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 07/12/26.
//

import SwiftUI

struct AppRouteDestinationView: View {
    let route: AppRoute
    var body: some View {
        switch route {
        case .assistantConversation:
            FeaturePlaceholderView(
                icon: "bubble.left.and.bubble.right",
                title: "Investigation",
                message: "Your AI investigation workspace."
            )
            .navigationTitle("Investigation")
            
        case .apiRequestDetail:
            FeaturePlaceholderView(
                icon: "network",
                title: "API Request Details",
                message: "Inspect request and response details"
            )
            .navigationTitle("Request Details")
            
        case .incidentDetail(let incidentID):
            FeaturePlaceholderView(
                icon: "exclamationmark.triangle",
                title: "Incident Details",
                message: "Incident ID: \(incidentID.uuidString)"
            )
            .navigationTitle("Incident Details")
            
        }
    }
}
