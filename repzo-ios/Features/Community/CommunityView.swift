import SwiftUI

struct CommunityView: View {
    var body: some View {
        // NOTE: spec.md defers full social feed/following/leaderboards to v2+.
        // Tab included per explicit request — keep scoped to "coming soon" until v2 is prioritized.
        PlaceholderScreen(title: "Community", systemImage: "person.2.fill", message: "Coming in a future update.")
    }
}

#Preview { CommunityView() }
