//
//  BottomNavBar.swift
//  repzo-ios
//
//  Shared bottom navigation bar, used app-wide via RootTabView.
//  Explicit component (not system TabView chrome) so styling and
//  behavior stay fully in our control and stay consistent.
//

import SwiftUI

struct BottomNavBar: View {
    @Binding var selection: AppTab

    var body: some View {
        HStack(spacing: 0) {
            ForEach(AppTab.allCases) { tab in
                tabButton(tab)
            }
        }
        .padding(.top, AppSpacing.sm)
        .padding(.bottom, AppSpacing.xs)
        .background(AppColors.background)
        .overlay(alignment: .top) {
            Divider()
        }
    }

    private func tabButton(_ tab: AppTab) -> some View {
        let isSelected = selection == tab
        return Button {
            selection = tab
        } label: {
            VStack(spacing: 4) {
                Image(systemName: tab.systemImage)
                    .font(.system(size: 20, weight: isSelected ? .semibold : .regular))
                Text(tab.title)
                    .font(.system(size: 11, weight: isSelected ? .semibold : .regular))
            }
            .foregroundStyle(isSelected ? AppColors.primary : AppColors.textSecondary)
            .frame(maxWidth: .infinity)
        }
        .accessibilityLabel(tab.title)
        .accessibilityAddTraits(isSelected ? [.isSelected] : [])
    }
}

#Preview {
    BottomNavBar(selection: .constant(.home))
}
