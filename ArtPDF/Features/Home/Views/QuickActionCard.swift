//
//  QuickActionCard.swift
//  ArtPDF
//
//  Created by Davron Usmanov on 15/01/26.
//

import SwiftUI

struct QuickActionCard: View {
    
    // MARK: - Properties
    
    let action: QuickAction
    var onTap: (() -> Void)?
    
    // MARK: - Body
    
    var body: some View {
        Button(action: { onTap?() }) {
            if action.isPrimary {
                primaryCard
            } else {
                secondaryCard
            }
        }
        .buttonStyle(.plain)
    }
    
    // MARK: - Primary Card (Scan Document)
    
    private var primaryCard: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(action.title)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(action.subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.8))
            }
            
            Spacer()
            
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.2))
                    .frame(width: 44, height: 44)
                
                Image(systemName: action.icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 20)
        .background(LinearGradient.primaryBlue)
        .cornerRadius(16)
    }
    
    // MARK: - Secondary Card (Convert, Edit, Merge, More)
    
    private var secondaryCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(action.iconColor.opacity(0.15))
                    .frame(width: 40, height: 40)
                
                Image(systemName: action.icon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(action.iconColor)
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(action.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.textPrimary)
                
                Text(action.subtitle)
                    .font(.system(size: 12))
                    .foregroundColor(.textSecondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color.backgroundCard)
        .cornerRadius(14)
    }
}

// MARK: - Preview

#Preview {
    ZStack {
        Color.backgroundPrimary.ignoresSafeArea()
        VStack(spacing: 16) {
            QuickActionCard(action: QuickAction.mockActions[0])
            
            HStack(spacing: 12) {
                QuickActionCard(action: QuickAction.mockActions[1])
                QuickActionCard(action: QuickAction.mockActions[2])
            }
        }
        .padding()
    }
}
