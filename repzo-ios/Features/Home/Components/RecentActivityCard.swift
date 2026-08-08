import SwiftUI

struct RecentActivityCard: View {
    let activities: [ActivityItem]
    let onViewAll: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            HStack {
                Text("Recent Activity")
                    .font(AppFonts.headline)
                    .foregroundStyle(AppColors.textPrimary)
                Spacer()
                Button("View All", action: onViewAll)
                    .font(AppFonts.caption)
                    .foregroundStyle(AppColors.textSecondary)
            }

            VStack(spacing: AppSpacing.md) {
                ForEach(activities) { item in
                    row(item)
                }
            }
        }
        .padding(AppSpacing.md)
        .background(AppColors.secondaryBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppRadius.md))
    }

    private func row(_ item: ActivityItem) -> some View {
        HStack(spacing: AppSpacing.sm) {
            ZStack {
                Circle().fill(item.tint.opacity(0.15))
                Image(systemName: item.systemImage)
                    .foregroundStyle(item.tint)
                    .font(.system(size: 14, weight: .semibold))
            }
            .frame(width: 34, height: 34)

            VStack(alignment: .leading, spacing: 2) {
                Text(item.title).font(AppFonts.callout.bold())
                Text(item.subtitle).font(AppFonts.caption).foregroundStyle(AppColors.textSecondary)
            }

            Spacer()

            Text(item.trailingText)
                .font(AppFonts.caption.bold())
                .foregroundStyle(item.trailingTint)
        }
    }
}

#Preview {
    RecentActivityCard(
        activities: [
            ActivityItem(systemImage: "figure.run", tint: AppColors.running, title: "Morning 5K Run", subtitle: "Yesterday · 28:45", trailingText: "320 kcal", trailingTint: AppColors.textSecondary)
        ],
        onViewAll: {}
    )
    .padding()
}
