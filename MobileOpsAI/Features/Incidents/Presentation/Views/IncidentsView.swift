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
            FeaturePlaceholderView(
                icon: "exclamationmark.triangle",
                title: "Incidents",
                message: "Review and investigate application incidents."
            )
            .navigationTitle("Incidents")
        }
    }
}

#Preview {
    IncidentsView()
}
