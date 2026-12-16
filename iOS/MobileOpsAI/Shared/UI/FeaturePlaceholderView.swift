//
//  FeaturePlaceholderView.swift
//  MobileOpsAI
//
//  Created by ANUJ KUMAR CHOUBEY on 02/12/26.
//

import SwiftUI

struct FeaturePlaceholderView: View {
    let icon: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundStyle(.secondary)

            Text(title)
                .font(.title2)
                .fontWeight(.semibold)

            Text(message)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}
