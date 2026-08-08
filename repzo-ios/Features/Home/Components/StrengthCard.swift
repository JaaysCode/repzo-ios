import SwiftUI

struct StrengthCard: View {
    let summary: StrengthSummary

    var body: some View {
        DashboardCard(title: "Strength This Week", systemImage: "dumbbell.fill") {
            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                Text("PR: \(summary.latestPR)")
                    .font(AppFonts.body.bold())
                HStack(spacing: AppSpacing.lg) {
                    metric(value: "\(summary.sessionsThisWeek)", label: "Sessions")
                    metric(value: "\(summary.weeklyVolumeKg) kg", label: "Volume")
                }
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
    StrengthCard(summary: StrengthSummary(latestPR: "Back Squat · 100kg x 3", weeklyVolumeKg: 8240, sessionsThisWeek: 3))
        .padding()
}
