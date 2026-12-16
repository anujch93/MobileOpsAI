//
//  TabCoordinator.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 07/12/26.
//

import SwiftUI
import Observation

@MainActor
@Observable
final class TabCoordinator {
    let tab: AppTab
    var path = NavigationPath()
    
    init(tab: AppTab) {
        self.tab = tab
    }
    
    func push(_ route: AppRoute) {
        path.append(route)
    }
    
    func popToRoot() {
        path = NavigationPath()
    }
    
    var pathBinding: Binding<NavigationPath> {
        Binding(
            get: { self.path },
            set: { self.path = $0 }
        )

    }
}
