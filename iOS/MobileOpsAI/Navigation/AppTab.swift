//
//  APPTab.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 01/12/26.
//

import SwiftUI

enum AppTab: Hashable, CaseIterable {
    case dashboard
    case assistant
    case apiDebugger
    case incidents
    
    var title: String {
        switch self {
        case .dashboard:
            return "Dashboard"
        case .assistant:
            return "Assistant"
        case .apiDebugger:
            return "API Debugger"
        case .incidents:
            return "Incidents"
        }
    }
    
    var systemImage: String {
        switch self {
        case .dashboard:
            return "square.grid.2x2"
        case .assistant:
            return "bubble.left.and.bubble.right"
        case .apiDebugger:
            return "terminal"
        case .incidents:
            return "exclamationmark.triangle"
        }
    }
}
