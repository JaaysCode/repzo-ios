import SwiftUI

struct WeightCard: View {
    let summary: WeightSummary

    private var trendColor: Color {
        summary.deltaKg <= 0 ? AppColors.success : AppColors.textSecondary
    }

    private var trendText: String {
        let sign = summary.deltaKg > 0 ? "+" : ""
        return "\(sign)\(String(format: "%.1f", summary.deltaKg)) kg this week"
    }

    var body: some View {
        DashboardCard(title: "Weight", systemImage: "scalemass.fill") {
            HStack(alignment: .firstTextBaseline, spacing: AppSpacing.sm) {
                Text(String(format: "%.1f kg", summary.currentKg))
                    .font(AppFonts.body.bold())
                Text(trendText)
                    .font(AppFonts.caption)
                    .foregroundStyle(trendColor)
            }
        }
    }
}

#Preview {
    WeightCard(summary: WeightSummary(currentKg: 78.2, deltaKg: -0.4))
        .padding()
}
