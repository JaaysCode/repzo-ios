import SwiftUI

struct NutritionCard: View {
    let summary: NutritionSummary

    var body: some View {
        DashboardCard(title: "Nutrition Today", systemImage: "fork.knife") {
            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                HStack {
                    Text("\(summary.caloriesLogged) kcal")
                        .font(AppFonts.body.bold())
                    Text("/ \(summary.calorieTarget) target")
                        .font(AppFonts.caption)
                        .foregroundStyle(AppColors.textSecondary)
                }
                MetricProgressBar(
                    value: Double(summary.caloriesLogged),
                    total: Double(summary.calorieTarget)
                )
                Text("\(summary.proteinG)g / \(summary.proteinTargetG)g protein")
                    .font(AppFonts.caption)
                    .foregroundStyle(AppColors.textSecondary)
            }
        }
    }
}

#Preview {
    NutritionCard(summary: NutritionSummary(
        caloriesLogged: 1640, calorieTarget: 2400, proteinG: 98, proteinTargetG: 150
    ))
    .padding()
}
