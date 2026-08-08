//
//  RootTabView.swift
//  repzo-ios
//
//  App shell after sign-in: current tab's screen on top, shared
//  BottomNavBar pinned via safeAreaInset — order left→right is
//  Lifting · Community · Home · Meals · Running (AppTab.allCases).
//

import SwiftUI

struct RootTabView: View {
    @State private var selection: AppTab = .home

    var body: some View {
        currentScreen
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .safeAreaInset(edge: .bottom, spacing: 0) {
                BottomNavBar(selection: $selection)
            }
    }

    @ViewBuilder
    private var currentScreen: some View {
        switch selection {
        case .lifting: LiftingView()
        case .community: CommunityView()
        case .home: HomeView()
        case .meals: MealsView()
        case .running: RunningView()
        }
    }
}

#Preview {
    RootTabView()
}
