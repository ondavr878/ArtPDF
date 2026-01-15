//
//  QuickActionsGrid.swift
//  ArtPDF
//
//  Created by Davron Usmanov on 15/01/26.
//

import SwiftUI

struct QuickActionsGrid: View {
    
    // MARK: - Properties
    
    let actions: [QuickAction]
    var onActionTap: ((QuickAction) -> Void)?
    
    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    // MARK: - Body
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section Title
            Text("QUICK ACTIONS")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.textSecondary)
                .tracking(0.5)
            
            // Primary Action (Scan Document)
            if let primaryAction = actions.first(where: { $0.isPrimary }) {
                QuickActionCard(action: primaryAction) {
                    onActionTap?(primaryAction)
                }
            }
            
            // Secondary Actions Grid
            let secondaryActions = actions.filter { !$0.isPrimary }
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(secondaryActions) { action in
                    QuickActionCard(action: action) {
                        onActionTap?(action)
                    }
                }
            }
        }
    }
}

// MARK: - Preview

#Preview {
    ZStack {
        Color.backgroundPrimary.ignoresSafeArea()
        QuickActionsGrid(actions: QuickAction.mockActions)
            .padding()
    }
}
