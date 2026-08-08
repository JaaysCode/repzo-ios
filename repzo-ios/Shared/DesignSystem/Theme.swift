//
//  Theme.swift
//  repzo-ios
//
//  Global design tokens: colors, typography, spacing, radius.
//  Palette locked to Vino. Edit hex values here to restyle the
//  whole app.
//

import SwiftUI

// MARK: - Colors

enum AppColors {
    // Brand — Paleta Vino
    static let primary = Color(hex: "#791F1F")  // Primario · Vino
    static let accent = primary

    // Semantic
    static let progress = Color(hex: "#1D9E75") // Progreso · Teal
    static let running = Color(hex: "#378ADD")  // Running · Azul
    static let base = Color(hex: "#2C2C2A")     // Base · Gris carbón
    static let alert = Color(hex: "#E24B4A")    // Error · Rojo claro

    // Legacy aliases — kept so existing call sites don't churn.
    static let success = progress
    static let warning = alert
    static let error = alert

    // Neutrals — light/dark pairs built around Base. Auto-switches
    // w/ system appearance (see Color(light:dark:)).
    static let background = Color(light: "#FFFFFF", dark: "#2C2C2A")
    static let secondaryBackground = Color(light: "#F2F1EF", dark: "#3A3A38")
    static let textPrimary = Color(light: "#2C2C2A", dark: "#F5F5F3")
    static let textSecondary = Color(light: "#6B6B68", dark: "#A8A8A5")
    static let border = Color(light: "#E2E1DE", dark: "#46453F")
}

// MARK: - Typography

enum AppFonts {
    static let largeTitle = Font.system(.largeTitle, weight: .bold)
    static let title = Font.system(.title, weight: .semibold)
    static let headline = Font.system(.headline)
    static let body = Font.system(.body)
    static let callout = Font.system(.callout)
    static let caption = Font.system(.caption)
}

// MARK: - Spacing

enum AppSpacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
}

// MARK: - Radius

enum AppRadius {
    static let sm: CGFloat = 6
    static let md: CGFloat = 12
    static let lg: CGFloat = 20
}

// MARK: - Shadows

enum AppShadow {
    static let card = Color.black.opacity(0.08)
}
