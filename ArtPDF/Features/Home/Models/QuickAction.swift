//
//  QuickAction.swift
//  ArtPDF
//
//  Created by Davron Usmanov on 15/01/26.
//

import SwiftUI

struct QuickAction: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let icon: String
    let iconColor: Color
    let isPrimary: Bool
    
    init(
        title: String,
        subtitle: String,
        icon: String,
        iconColor: Color = .accentBlue,
        isPrimary: Bool = false
    ) {
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.iconColor = iconColor
        self.isPrimary = isPrimary
    }
}

// MARK: - Mock Data

extension QuickAction {
    static let mockActions: [QuickAction] = [
        QuickAction(
            title: "Scan Document",
            subtitle: "Capture & Save to PDF",
            icon: "camera.fill",
            iconColor: .white,
            isPrimary: true
        ),
        QuickAction(
            title: "Convert",
            subtitle: "To Word/Excel",
            icon: "arrow.triangle.2.circlepath",
            iconColor: .accentBlue
        ),
        QuickAction(
            title: "Edit PDF",
            subtitle: "Annotate & Sign",
            icon: "pencil.tip.crop.circle",
            iconColor: .iconPurple
        ),
        QuickAction(
            title: "Merge",
            subtitle: "Organize Pages",
            icon: "arrow.up.doc.on.clipboard",
            iconColor: .iconGreen
        ),
        QuickAction(
            title: "More",
            subtitle: "All Tools",
            icon: "ellipsis",
            iconColor: .iconOrange
        )
    ]
}
