//
//  HomeViewModel.swift
//  repzo-ios
//
//  Mock data for now — replace w/ Core/Services calls once the
//  workout/meal/insight endpoints exist. Shapes follow the MVP
//  feature set in hybrid-fitness-app-spec.md.
//

import SwiftUI

struct TrainingInsight: Identifiable {
    let id = UUID()
    let message: String
    let severity: Severity

    enum Severity {
        case info, warning

        var iconName: String {
            switch self {
            case .info: return "sparkles"
            case .warning: return "exclamationmark.triangle.fill"
            }
        }
    }
}

struct StreakSummary {
    let currentDays: Int
    let goalDays: Int
}

struct WorkoutFocus {
    let title: String
    let durationMinutes: Int
    let intensity: String
    let bodyFocus: String

    var metaLine: String { "\(durationMinutes) Min · \(intensity) · \(bodyFocus)" }
}

struct QuickStats {
    let recoveryPercent: Int
    let caloriesToday: Int
    let strainScore: Double
}

struct ActivityItem: Identifiable {
    let id = UUID()
    let systemImage: String
    let tint: Color
    let title: String
    let subtitle: String
    let trailingText: String
    let trailingTint: Color
}

// NutritionSummary/RunningSummary/StrengthSummary/WeightSummary kept —
// still used by their respective cards elsewhere, just not on Home.
struct NutritionSummary {
    let caloriesLogged: Int
    let calorieTarget: Int
    let proteinG: Int
    let proteinTargetG: Int
}

struct RunningSummary {
    let weeklyDistanceKm: Double
    let avgPacePerKm: String
    let lastRunDaysAgo: Int
}

struct StrengthSummary {
    let latestPR: String
    let weeklyVolumeKg: Int
    let sessionsThisWeek: Int
}

struct WeightSummary {
    let currentKg: Double
    let deltaKg: Double // negative = down this week
}

@Observable
final class HomeViewModel {
    var userName: String = "Alex"

    var streak = StreakSummary(currentDays: 12, goalDays: 30)

    var todayFocus = WorkoutFocus(
        title: "Hybrid Strength & Cardio",
        durationMinutes: 45,
        intensity: "High Intensity",
        bodyFocus: "Full Body"
    )

    var quickStats = QuickStats(recoveryPercent: 82, caloriesToday: 1_640, strainScore: 16.4)

    var insight = TrainingInsight(
        message: "High lifting volume this week may slow tomorrow's long run. Consider an easier pace.",
        severity: .warning
    )

    var recentActivities: [ActivityItem] = [
        ActivityItem(
            systemImage: "figure.run", tint: AppColors.running,
            title: "Morning 5K Run", subtitle: "Yesterday · 28:45",
            trailingText: "320 kcal", trailingTint: AppColors.textSecondary
        ),
        ActivityItem(
            systemImage: "dumbbell.fill", tint: AppColors.primary,
            title: "Upper Body Power", subtitle: "Tue, Oct 24 · 45:00",
            trailingText: "8,500 kg", trailingTint: AppColors.textSecondary
        )
    ]

    // Retained for reuse in other screens (e.g. a future Progress view).
    var nutrition = NutritionSummary(caloriesLogged: 1_640, calorieTarget: 2_400, proteinG: 98, proteinTargetG: 150)
    var running = RunningSummary(weeklyDistanceKm: 18.4, avgPacePerKm: "5:32", lastRunDaysAgo: 1)
    var strength = StrengthSummary(latestPR: "Back Squat · 100kg x 3", weeklyVolumeKg: 8_240, sessionsThisWeek: 3)
    var weight = WeightSummary(currentKg: 78.2, deltaKg: -0.4)

    // TODO: load real data from Core/Services once endpoints exist
    func refresh() async {}
    func startWorkout() {}
    func viewAllActivity() {}
    func openInsightDetail() {}
}
