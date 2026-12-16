//
//  AppCoordinator.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 07/12/26.
//

import Foundation
import Observation
import SwiftUI

@MainActor
@Observable

final class AppCoordinator {
    var selectedTab: AppTab = .dashboard
    private(set) var tabCoordinators: [AppTab: TabCoordinator]
    
    init() {
        tabCoordinators = Dictionary(
            uniqueKeysWithValues: AppTab.allCases.map {
                ($0, TabCoordinator(tab: $0))
            }
        )
    }
    
    func coordinator(for tab: AppTab) -> TabCoordinator {
        guard let coordinator = tabCoordinators[tab] else {
            fatalError("Missing coordinaror for \(tab)")
        }
        return coordinator
    }
    
    func selectedTab(_ tab: AppTab) {
        selectedTab = tab
    }
}
