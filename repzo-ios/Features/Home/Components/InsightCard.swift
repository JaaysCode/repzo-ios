//
//  InsightCard.swift
//  repzo-ios
//
//  The cross-training insight card — spec calls this out as the
//  app's core differentiator, "surfaced as a simple daily/weekly
//  card, not a buried report."
//

import SwiftUI

struct InsightCard: View {
    let insight: TrainingInsight
    var onReadMore: () -> Void = {}

    private var tintColor: Color {
        switch insight.severity {
        case .info: return AppColors.primary
        case .warning: return AppColors.alert
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            HStack(spacing: AppSpacing.xs) {
                ZStack {
                    Circle().fill(tintColor.opacity(0.15))
                    Image(systemName: insight.severity.iconName)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(tintColor)
                }
                .frame(width: 32, height: 32)

                Text("HYBRID INSIGHT")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AppColors.textSecondary)
                    .tracking(0.5)
            }

            Text(insight.message)
                .font(AppFonts.callout)
                .foregroundStyle(AppColors.textPrimary)
                .fixedSize(horizontal: false, vertical: true)

            Button(action: onReadMore) {
                Text("Read full analysis →")
                    .font(AppFonts.caption.bold())
                    .foregroundStyle(tintColor)
            }
        }
        .padding(AppSpacing.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppColors.secondaryBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppRadius.md))
    }
}

#Preview {
    InsightCard(insight: TrainingInsight(
        message: "High lifting volume this week may slow tomorrow's long run.",
        severity: .warning
    ))
    .padding()
}
