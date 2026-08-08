//
//  PlaceholderScreen.swift
//  repzo-ios
//
//  Stand-in for tabs whose module isn't built yet.
//

import SwiftUI

struct PlaceholderScreen: View {
    let title: String
    let systemImage: String
    let message: String

    var body: some View {
        VStack(spacing: AppSpacing.md) {
            Image(systemName: systemImage)
                .font(.system(size: 40))
                .foregroundStyle(AppColors.textSecondary)
            Text(title).font(AppFonts.title)
            Text(message)
                .font(AppFonts.callout)
                .foregroundStyle(AppColors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, AppSpacing.xl)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColors.background)
    }
}

#Preview {
    PlaceholderScreen(title: "Weight", systemImage: "scalemass.fill", message: "Coming soon.")
}
