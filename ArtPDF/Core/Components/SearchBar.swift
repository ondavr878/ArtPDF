//
//  SearchBar.swift
//  ArtPDF
//
//  Created by Davron Usmanov on 15/01/26.
//

import SwiftUI

struct SearchBar: View {
    
    // MARK: - Properties
    
    @Binding var text: String
    var placeholder: String = "Search for PDF, JPG..."
    var onFilterTapped: (() -> Void)?
    
    // MARK: - Body
    
    var body: some View {
        HStack(spacing: 12) {
            // Search Icon
            Image(systemName: "magnifyingglass")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.textSecondary)
            
            // Text Field
            TextField("", text: $text, prompt: Text(placeholder)
                .foregroundColor(.textSecondary))
                .font(.system(size: 16))
                .foregroundColor(.textPrimary)
            
            Spacer()
            
            // Filter Button
            Button(action: { onFilterTapped?() }) {
                Image(systemName: "slider.horizontal.3")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.textSecondary)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color.backgroundSecondary)
        .cornerRadius(12)
    }
}

// MARK: - Preview

#Preview {
    ZStack {
        Color.backgroundPrimary.ignoresSafeArea()
        SearchBar(text: .constant(""))
            .padding()
    }
}
