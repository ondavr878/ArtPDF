//
//  DocumentRow.swift
//  ArtPDF
//
//  Created by Davron Usmanov on 15/01/26.
//

import SwiftUI

struct DocumentRow: View {
    
    // MARK: - Properties
    
    let document: RecentDocument
    var onTap: (() -> Void)?
    var onMenuTap: (() -> Void)?
    
    // MARK: - Body
    
    var body: some View {
        Button(action: { onTap?() }) {
            HStack(spacing: 14) {
                // File Icon
                fileIcon
                
                // File Info
                VStack(alignment: .leading, spacing: 4) {
                    Text(document.name)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.textPrimary)
                        .lineLimit(1)
                    
                    HStack(spacing: 6) {
                        Text(document.fileSize)
                            .font(.system(size: 13))
                            .foregroundColor(.textSecondary)
                        
                        Text("•")
                            .font(.system(size: 13))
                            .foregroundColor(.textSecondary)
                        
                        Text(document.date)
                            .font(.system(size: 13))
                            .foregroundColor(.textSecondary)
                    }
                }
                
                Spacer()
                
                // Menu Button
                Button(action: { onMenuTap?() }) {
                    Image(systemName: "ellipsis")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.textSecondary)
                        .rotationEffect(.degrees(90))
                        .frame(width: 32, height: 32)
                }
            }
            .padding(.vertical, 12)
        }
        .buttonStyle(.plain)
    }
    
    // MARK: - File Icon
    
    private var fileIcon: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(document.fileType.color.opacity(0.15))
                .frame(width: 48, height: 48)
            
            Image(systemName: document.fileType.icon)
                .font(.system(size: 20, weight: .medium))
                .foregroundColor(document.fileType.color)
        }
    }
}

// MARK: - Preview

#Preview {
    ZStack {
        Color.backgroundPrimary.ignoresSafeArea()
        VStack(spacing: 0) {
            ForEach(RecentDocument.mockDocuments) { document in
                DocumentRow(document: document)
                    .padding(.horizontal)
            }
        }
    }
}
