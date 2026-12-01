//
//  MainTabView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 01/12/26.
//

import SwiftUI

struct MainTabView: View {
    
    @State private var selectedTab: AppTab = .dashboard
    
    var body: some View {
        TabView(selection: $selectedTab) {
            
            DashboardView()
                .tabItem {
                    Label(
                        AppTab.dashboard.title,
                        systemImage: AppTab.dashboard.systemImage
                    )
                }
                .tag(AppTab.dashboard)
            
            AssistantView()
                .tabItem {
                    Label (
                        AppTab.assistant.title,
                        systemImage: AppTab.assistant.systemImage
                    )
                }
                .tag(AppTab.assistant)
            
            APIDebuggerView()
                .tabItem {
                    Label (
                        AppTab.apiDebugger.title,
                        systemImage: AppTab.apiDebugger.systemImage
                    )
                }
                .tag(AppTab.apiDebugger)
            
            IncidentsView()
                .tabItem {
                    Label (
                        AppTab.incidents.title,
                        systemImage: AppTab.incidents.systemImage
                    )
                }
                .tag(AppTab.incidents)
        }
    }
}

#Preview {
    MainTabView()
}
