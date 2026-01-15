//
//  RecentDocument.swift
//  ArtPDF
//
//  Created by Davron Usmanov on 15/01/26.
//

import SwiftUI

struct RecentDocument: Identifiable {
    let id = UUID()
    let name: String
    let fileSize: String
    let date: String
    let fileType: FileType
    
    enum FileType {
        case pdf
        case word
        case image
        
        var icon: String {
            switch self {
            case .pdf: return "doc.fill"
            case .word: return "doc.text.fill"
            case .image: return "photo.fill"
            }
        }
        
        var color: Color {
            switch self {
            case .pdf: return .filePDF
            case .word: return .fileWord
            case .image: return .fileImage
            }
        }
    }
}

// MARK: - Mock Data

extension RecentDocument {
    static let mockDocuments: [RecentDocument] = [
        RecentDocument(
            name: "Invoice_Oct.pdf",
            fileSize: "2.4 MB",
            date: "2 hours ago",
            fileType: .pdf
        ),
        RecentDocument(
            name: "Contract_Signed_Final.d...",
            fileSize: "1.8 MB",
            date: "Yesterday",
            fileType: .word
        ),
        RecentDocument(
            name: "Receipt_001.jpg",
            fileSize: "450 KB",
            date: "Oct 24",
            fileType: .image
        ),
        RecentDocument(
            name: "Proposal_v2.pdf",
            fileSize: "3.2 MB",
            date: "Oct 22",
            fileType: .pdf
        )
    ]
}
