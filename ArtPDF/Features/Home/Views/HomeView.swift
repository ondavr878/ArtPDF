//
//  HomeView.swift
//  ArtPDF
//
//  Created by Davron Usmanov on 15/01/26.
//

import SwiftUI

struct HomeView: View {
    
    // MARK: - Properties
    
    @State private var searchText = ""
    
    private let userName = "Alex"
    private let quickActions = QuickAction.mockActions
    private let recentDocuments = RecentDocument.mockDocuments
    
    // MARK: - Body
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 24) {
                // Header
                headerView
                
                // Search Bar
                SearchBar(text: $searchText)
                
                // Quick Actions
                QuickActionsGrid(actions: quickActions) { action in
                    handleQuickAction(action)
                }
                
                // Recent Documents
                RecentDocumentsSection(
                    documents: recentDocuments,
                    onSeeAllTap: handleSeeAllDocuments,
                    onDocumentTap: handleDocumentTap,
                    onDocumentMenuTap: handleDocumentMenu
                )
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 100) // Space for tab bar
        }
        .background(Color.backgroundPrimary)
    }
    
    // MARK: - Header View
    
    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(greeting)
                    .font(.system(size: 14))
                    .foregroundColor(.textSecondary)
                
                Text("Welcome back, \(userName)")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.textPrimary)
            }
            
            Spacer()
            
            // Avatar
            avatarView
        }
    }
    
    // MARK: - Avatar View
    
    private var avatarView: some View {
        Circle()
            .fill(
                LinearGradient(
                    colors: [.orange, .pink],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: 44, height: 44)
            .overlay(
                Text(String(userName.prefix(1)))
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
            )
    }
    
    // MARK: - Greeting
    
    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12:
            return "Good Morning"
        case 12..<17:
            return "Good Afternoon"
        case 17..<21:
            return "Good Evening"
        default:
            return "Good Night"
        }
    }
    
    // MARK: - Action Handlers
    
    private func handleQuickAction(_ action: QuickAction) {
        // TODO: Implement action handling
        print("Tapped: \(action.title)")
    }
    
    private func handleSeeAllDocuments() {
        // TODO: Navigate to all documents
        print("See all documents tapped")
    }
    
    private func handleDocumentTap(_ document: RecentDocument) {
        // TODO: Open document
        print("Document tapped: \(document.name)")
    }
    
    private func handleDocumentMenu(_ document: RecentDocument) {
        // TODO: Show document menu
        print("Document menu: \(document.name)")
    }
}

// MARK: - Preview

#Preview {
    HomeView()
}
