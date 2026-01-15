//
//  Color+Theme.swift
//  ArtPDF
//
//  Created by Davron Usmanov on 15/01/26.
//

import SwiftUI

extension Color {
    
    // MARK: - Background Colors
    
    /// Primary background color - darkest
    static let backgroundPrimary = Color(hex: "0D1117")
    
    /// Secondary background color - slightly lighter
    static let backgroundSecondary = Color(hex: "161B22")
    
    /// Card background color
    static let backgroundCard = Color(hex: "21262D")
    
    // MARK: - Accent Colors
    
    /// Primary accent blue
    static let accentBlue = Color(hex: "2196F3")
    
    /// Gradient start color
    static let gradientStart = Color(hex: "1976D2")
    
    /// Gradient end color
    static let gradientEnd = Color(hex: "2196F3")
    
    // MARK: - Text Colors
    
    /// Primary text color - white
    static let textPrimary = Color.white
    
    /// Secondary text color - muted gray
    static let textSecondary = Color(hex: "8B949E")
    
    // MARK: - Icon Colors
    
    /// Purple accent for icons
    static let iconPurple = Color(hex: "9C27B0")
    
    /// Green accent for icons
    static let iconGreen = Color(hex: "4CAF50")
    
    /// Orange accent for icons
    static let iconOrange = Color(hex: "FF9800")
    
    // MARK: - File Type Colors
    
    /// PDF file icon color
    static let filePDF = Color(hex: "F44336")
    
    /// Word document icon color
    static let fileWord = Color(hex: "2196F3")
    
    /// Image file icon color
    static let fileImage = Color(hex: "9C27B0")
    
    // MARK: - Initializer
    
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Gradient Helpers

extension LinearGradient {
    /// Primary blue gradient for accent elements
    static let primaryBlue = LinearGradient(
        colors: [.gradientStart, .gradientEnd],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
