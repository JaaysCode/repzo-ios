import SwiftUI

struct RunningCard: View {
    let summary: RunningSummary

    var body: some View {
        DashboardCard(title: "Running This Week", systemImage: "figure.run", tint: AppColors.running) {
            HStack(spacing: AppSpacing.lg) {
                metric(value: String(format: "%.1f km", summary.weeklyDistanceKm), label: "Distance")
                metric(value: "\(summary.avgPacePerKm) /km", label: "Avg pace")
                metric(value: "\(summary.lastRunDaysAgo)d ago", label: "Last run")
            }
        }
    }

    private func metric(value: String, label: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value).font(AppFonts.body.bold())
            Text(label).font(AppFonts.caption).foregroundStyle(AppColors.textSecondary)
        }
    }
}

#Preview {
    RunningCard(summary: RunningSummary(weeklyDistanceKm: 18.4, avgPacePerKm: "5:32", lastRunDaysAgo: 1))
        .padding()
}
