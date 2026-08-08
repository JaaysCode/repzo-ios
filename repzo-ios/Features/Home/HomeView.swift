//
//  HomeView.swift
//  repzo-ios
//
//  Home tab: isotype + welcome header, streak, today's workout
//  CTA, quick stats, cross-training insight, recent activity feed.
//

import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.md) {
                header

                StreakCard(streak: viewModel.streak)

                TodayFocusCard(focus: viewModel.todayFocus, onStart: viewModel.startWorkout)

                QuickStatsRow(stats: viewModel.quickStats)

                InsightCard(insight: viewModel.insight, onReadMore: viewModel.openInsightDetail)

                RecentActivityCard(activities: viewModel.recentActivities, onViewAll: viewModel.viewAllActivity)
            }
            .padding(AppSpacing.md)
        }
        .background(AppColors.background)
        .task { await viewModel.refresh() }
    }

    private var header: some View {
        HStack(spacing: AppSpacing.sm) {
            Image(systemName: "figure.strengthtraining.traditional") // isotype placeholder — swap for real mark asset
                .font(.system(size: 28))
                .foregroundStyle(AppColors.primary)
                .accessibilityHidden(true)

            Text("Welcome, \(viewModel.userName)")
                .font(AppFonts.title)
                .foregroundStyle(AppColors.textPrimary)

            Spacer()
        }
        .padding(.top, AppSpacing.sm)
    }
}

#Preview {
    // Previewing HomeView alone won't show the bottom nav — that
    // bar lives in RootTabView (the app shell), not per-screen.
    RootTabView()
}
