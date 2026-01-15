//
//  RecentDocumentsSection.swift
//  ArtPDF
//
//  Created by Davron Usmanov on 15/01/26.
//

import SwiftUI

struct RecentDocumentsSection: View {
    
    // MARK: - Properties
    
    let documents: [RecentDocument]
    var onSeeAllTap: (() -> Void)?
    var onDocumentTap: ((RecentDocument) -> Void)?
    var onDocumentMenuTap: ((RecentDocument) -> Void)?
    
    // MARK: - Body
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Header
            headerView
            
            // Documents List
            VStack(spacing: 0) {
                ForEach(documents) { document in
                    DocumentRow(document: document) {
                        onDocumentTap?(document)
                    } onMenuTap: {
                        onDocumentMenuTap?(document)
                    }
                }
            }
        }
    }
    
    // MARK: - Header View
    
    private var headerView: some View {
        HStack {
            Text("Recent Documents")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.textPrimary)
            
            Spacer()
            
            Button(action: { onSeeAllTap?() }) {
                Text("See All")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.accentBlue)
            }
        }
        .padding(.bottom, 8)
    }
}

// MARK: - Preview

#Preview {
    ZStack {
        Color.backgroundPrimary.ignoresSafeArea()
        RecentDocumentsSection(documents: RecentDocument.mockDocuments)
            .padding()
    }
}
