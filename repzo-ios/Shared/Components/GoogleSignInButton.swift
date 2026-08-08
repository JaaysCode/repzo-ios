//
//  GoogleSignInButton.swift
//  repzo-ios
//
//  Matches Google's official "Sign in with Google" button spec:
//  https://developers.google.com/identity/branding-guidelines
//  White background, official multicolor "G" mark (GoogleLogo
//  asset), #747775 border, #1F1F1F text — do not restyle these
//  per Google's brand rules.
//

import SwiftUI

private enum GoogleBrand {
    static let border = Color(hex: "#747775")
    static let text = Color(hex: "#1F1F1F")
}

struct GoogleSignInButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: AppSpacing.sm) {
                Image("GoogleLogo")
                    .resizable()
                    .frame(width: 18, height: 18)
                Text("Continue with Google")
                    .font(AppFonts.headline)
                    .foregroundStyle(GoogleBrand.text)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: AppRadius.md)
                    .stroke(GoogleBrand.border, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: AppRadius.md))
        }
        .accessibilityLabel("Continue with Google")
    }
}

#Preview {
    GoogleSignInButton(action: {})
        .padding()
}
