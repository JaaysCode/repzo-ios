//
//  DashboardCard.swift
//  repzo-ios
//
//  Shared card chrome for the Home widgets (nutrition, running,
//  strength, weight). Keeps every widget visually consistent.
//

import SwiftUI

struct DashboardCard<Content: View>: View {
    let title: String
    let systemImage: String
    var tint: Color = AppColors.primary
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            HStack(spacing: AppSpacing.xs) {
                Image(systemName: systemImage)
                    .foregroundStyle(tint)
                Text(title)
                    .font(AppFonts.headline)
                    .foregroundStyle(AppColors.textPrimary)
            }
            content
        }
        .padding(AppSpacing.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppColors.secondaryBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppRadius.md))
    }
}

struct MetricProgressBar: View {
    let value: Double
    let total: Double
    var tint: Color = AppColors.progress

    private var fraction: Double {
        guard total > 0 else { return 0 }
        return min(value / total, 1)
    }

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(AppColors.border.opacity(0.3))
                Capsule()
                    .fill(tint)
                    .frame(width: geo.size.width * fraction)
            }
        }
        .frame(height: 6)
    }
}
