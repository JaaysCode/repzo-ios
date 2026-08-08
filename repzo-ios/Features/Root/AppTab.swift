//
//  AppTab.swift
//  repzo-ios
//
//  The app's 5 top-level destinations. Order here IS the bottom
//  nav's left→right order — change it once, both follow.
//

import Foundation

enum AppTab: CaseIterable, Identifiable, Equatable {
    case lifting, community, home, meals, running

    var id: Self { self }

    var title: String {
        switch self {
        case .lifting: return "Lifting"
        case .community: return "Community"
        case .home: return "Home"
        case .meals: return "Meals"
        case .running: return "Running"
        }
    }

    var systemImage: String {
        switch self {
        case .lifting: return "dumbbell.fill"
        case .community: return "person.3"
        case .home: return "house"
        case .meals: return "fork.knife"
        case .running: return "figure.run"
        }
    }
}
