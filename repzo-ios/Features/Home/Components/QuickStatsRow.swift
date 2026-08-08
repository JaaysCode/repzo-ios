import SwiftUI

struct QuickStatsRow: View {
    let stats: QuickStats

    var body: some View {
        HStack(spacing: AppSpacing.sm) {
            tile(icon: "waveform.path.ecg", value: String(format: "%.1f", stats.strainScore), label: "STRAIN", tint: AppColors.progress)
            tile(icon: "bolt.heart.fill", value: "\(stats.recoveryPercent)%", label: "RECOVERY", tint: AppColors.primary)
            tile(icon: "flame.fill", value: "\(stats.caloriesToday)", label: "CALORIES", tint: AppColors.running)
        }
    }

    private func tile(icon: String, value: String, label: String, tint: Color) -> some View {
        VStack(spacing: AppSpacing.xs) {
            Image(systemName: icon)
                .foregroundStyle(tint)
            Text(value)
                .font(AppFonts.headline.bold())
                .foregroundStyle(AppColors.textPrimary)
            Text(label)
                .font(.system(size: 10, weight: .semibold))
                .foregroundStyle(AppColors.textSecondary)
                .tracking(0.5)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, AppSpacing.md)
        .background(AppColors.secondaryBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppRadius.md))
    }
}

#Preview {
    QuickStatsRow(stats: QuickStats(recoveryPercent: 82, caloriesToday: 1640, strainScore: 16.4))
        .padding()
}
