//
//  MainTabView.swift
//  ArtPDF
//
//  Created by Davron Usmanov on 15/01/26.
//

import SwiftUI

struct MainTabView: View {
    
    // MARK: - Properties
    
    @State private var selectedTab: Tab = .home
    
    // MARK: - Tab Definition
    
    enum Tab: String, CaseIterable {
        case home = "Home"
        case files = "Files"
        case tools = "Tools"
        case settings = "Settings"
        
        var icon: String {
            switch self {
            case .home: return "house.fill"
            case .files: return "folder.fill"
            case .tools: return "wrench.and.screwdriver.fill"
            case .settings: return "gearshape.fill"
            }
        }
    }
    
    // MARK: - Body
    
    var body: some View {
        ZStack(alignment: .bottom) {
            // Content
            tabContent
            
            // Custom Tab Bar
            customTabBar
        }
        .ignoresSafeArea(edges: .bottom)
    }
    
    // MARK: - Tab Content
    
    @ViewBuilder
    private var tabContent: some View {
        switch selectedTab {
        case .home:
            HomeView()
        case .files:
            PlaceholderView(title: "Files")
        case .tools:
            PlaceholderView(title: "Tools")
        case .settings:
            PlaceholderView(title: "Settings")
        }
    }
    
    // MARK: - Custom Tab Bar
    
    private var customTabBar: some View {
        HStack(spacing: 0) {
            ForEach(Tab.allCases, id: \.self) { tab in
                tabButton(for: tab)
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 12)
        .padding(.bottom, 28)
        .background(
            Color.backgroundSecondary
                .shadow(color: .black.opacity(0.3), radius: 10, y: -5)
        )
    }
    
    // MARK: - Tab Button
    
    private func tabButton(for tab: Tab) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                selectedTab = tab
            }
        } label: {
            VStack(spacing: 4) {
                Image(systemName: tab.icon)
                    .font(.system(size: 22, weight: .medium))
                    .foregroundColor(selectedTab == tab ? .accentBlue : .textSecondary)
                
                Text(tab.rawValue)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(selectedTab == tab ? .accentBlue : .textSecondary)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

// MARK: - Placeholder View

struct PlaceholderView: View {
    let title: String
    
    var body: some View {
        ZStack {
            Color.backgroundPrimary.ignoresSafeArea()
            
            VStack(spacing: 12) {
                Image(systemName: "doc.text.fill")
                    .font(.system(size: 48))
                    .foregroundColor(.textSecondary)
                
                Text(title)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.textPrimary)
                
                Text("Coming Soon")
                    .font(.system(size: 14))
                    .foregroundColor(.textSecondary)
            }
        }
    }
}

// MARK: - Preview

#Preview {
    MainTabView()
}
