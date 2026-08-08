import SwiftUI

struct StreakCard: View {
    let streak: StreakSummary

    private var fraction: Double {
        guard streak.goalDays > 0 else { return 0 }
        return min(Double(streak.currentDays) / Double(streak.goalDays), 1)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            HStack {
                Text("CURRENT STREAK")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AppColors.textSecondary)
                    .tracking(0.5)
                Spacer()
                Image(systemName: "flame.fill")
                    .foregroundStyle(AppColors.progress)
            }

            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text("\(streak.currentDays)")
                    .font(.system(size: 34, weight: .bold))
                Text("Days")
                    .font(AppFonts.callout)
                    .foregroundStyle(AppColors.textSecondary)
            }

            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                HStack {
                    Text("Goal: \(streak.goalDays) Days")
                        .font(AppFonts.caption)
                        .foregroundStyle(AppColors.textSecondary)
                    Spacer()
                    Text("\(Int(fraction * 100))%")
                        .font(AppFonts.caption.bold())
                        .foregroundStyle(AppColors.progress)
                }
                MetricProgressBar(value: Double(streak.currentDays), total: Double(streak.goalDays), tint: AppColors.progress)
            }
        }
        .padding(AppSpacing.md)
        .background(AppColors.secondaryBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppRadius.md))
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    StreakCard(streak: StreakSummary(currentDays: 12, goalDays: 30))
        .padding()
}
