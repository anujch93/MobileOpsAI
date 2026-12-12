//
//  MainTabView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 01/12/26.
//

import SwiftUI

struct MainTabView: View {
    
    @Environment(AppCoordinator.self) private var coordinator
    let apiClient: APIClient
    
    private var selectedTabBinding: Binding<AppTab> {
        Binding(
            get: { coordinator.selectedTab },
            set: { coordinator.selectedTab($0) }
        )
    }
    
    var body: some View {
        TabView(selection: selectedTabBinding) {
            
            NavigationStack(
                path: coordinator.coordinator(for: .dashboard).pathBinding
            ){
                DashboardView()
                    .navigationDestination(for: AppRoute.self) { route in
                        AppRouteDestinationView(route: route)
                    }
            }
            .tabItem {
                Label (
                    AppTab.dashboard.title,
                    systemImage: AppTab.dashboard.systemImage
                )
            }
            .tag(AppTab.dashboard)
            
            NavigationStack(
                path: coordinator.coordinator(for: .assistant).pathBinding
            ) {
                AssistantView()
                    .navigationDestination(for: AppRoute.self) { route in
                        AppRouteDestinationView(route: route)
                    }
            }
            .tabItem {
                Label(
                    AppTab.assistant.title,
                    systemImage: AppTab.assistant.systemImage
                )
            }
            .tag(AppTab.assistant)
            
            NavigationStack(
                path: coordinator.coordinator(for: .apiDebugger).pathBinding
            ) {
                APIDebuggerView(apiClient: apiClient)
                    .navigationDestination(for: AppRoute.self) { route in
                        AppRouteDestinationView(route: route)
                    }
            }
            .tabItem {
                Label(
                    AppTab.apiDebugger.title,
                    systemImage: AppTab.apiDebugger.systemImage
                )
            }
            .tag(AppTab.apiDebugger)
            
            NavigationStack(
                path: coordinator.coordinator(for: .incidents).pathBinding
            ) {
                IncidentsView()
                    .navigationDestination(for: AppRoute.self) { route in
                        AppRouteDestinationView(route: route)
                    }
            }
            .tabItem {
                Label(
                    AppTab.incidents.title,
                    systemImage: AppTab.incidents.systemImage
                )
            }
            .tag(AppTab.incidents)
        }
    }
}

#Preview {
    MainTabView(
        apiClient: APIClient(
            configuration: .development,
            httpClient: URLSessionHTTPClient()
        )
    )
    .environment(AppCoordinator())
}
