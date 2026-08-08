//
//  TodayFocusCard.swift
//  repzo-ios
//
//  Hero card for today's planned workout. Uses a brand gradient,
//  not a stock photo — swap the Rectangle fill for a real workout
//  photo (Image, remote or asset) once art is available.
//

import SwiftUI

struct TodayFocusCard: View {
    let focus: WorkoutFocus
    let onStart: () -> Void

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [AppColors.primary, AppColors.base],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Image(systemName: "figure.strengthtraining.traditional")
                .font(.system(size: 130))
                .foregroundStyle(.white.opacity(0.08))
                .offset(x: 90, y: -20)

            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                Text("TODAY'S FOCUS")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.white.opacity(0.85))
                    .tracking(1)

                Text(focus.title)
                    .font(.title2.weight(.bold))
                    .foregroundStyle(.white)

                Text(focus.metaLine)
                    .font(AppFonts.callout)
                    .foregroundStyle(.white.opacity(0.85))

                Button(action: onStart) {
                    HStack(spacing: 6) {
                        Image(systemName: "play.fill")
                        Text("Start Workout").fontWeight(.semibold)
                    }
                    .font(AppFonts.callout)
                    .foregroundStyle(AppColors.primary)
                    .padding(.horizontal, AppSpacing.md)
                    .padding(.vertical, AppSpacing.sm)
                    .background(Color.white)
                    .clipShape(Capsule())
                }
                .padding(.top, AppSpacing.xs)
            }
            .padding(AppSpacing.md)
        }
        .frame(height: 190)
        .clipShape(RoundedRectangle(cornerRadius: AppRadius.lg))
        .clipped()
    }
}

#Preview {
    TodayFocusCard(
        focus: WorkoutFocus(title: "Hybrid Strength & Cardio", durationMinutes: 45, intensity: "High Intensity", bodyFocus: "Full Body"),
        onStart: {}
    )
    .padding()
}
