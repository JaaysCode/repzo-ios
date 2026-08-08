//
//  WelcomeView.swift
//  repzo-ios
//
//  First screen a new user sees. HIG-aligned: Sign in with Apple
//  first and equally prominent (required alongside 3rd-party auth
//  per App Store guideline 4.8), Google below it, classic email
//  sign-in as a lower-emphasis fallback, sign-up as a text link.
//

import AuthenticationServices
import SwiftUI

struct WelcomeView: View {
    @State private var viewModel = WelcomeViewModel()

    var body: some View {
        VStack(spacing: AppSpacing.lg) {
            Spacer()

            branding

            Spacer()

            authOptions

            signUpLink
        }
        .padding(.bottom, AppSpacing.xl)
        .background(AppColors.background)
        .alert(
            "Sign-in failed",
            isPresented: Binding(
                get: { viewModel.errorMessage != nil },
                set: { if !$0 { viewModel.errorMessage = nil } }
            )
        ) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }

    // MARK: - Sections

    private var branding: some View {
        VStack(spacing: AppSpacing.sm) {
            Image(systemName: "figure.strengthtraining.traditional")
                .font(.system(size: 56))
                .foregroundStyle(AppColors.primary)
                .accessibilityHidden(true)
            Text("Repzo")
                .font(AppFonts.largeTitle)
            Text("Track your training, your way.")
                .font(AppFonts.callout)
                .foregroundStyle(AppColors.textSecondary)
        }
    }

    private var authOptions: some View {
        VStack(spacing: AppSpacing.md) {
            SignInWithAppleButton(.signIn) { request in
                viewModel.configureAppleRequest(request)
            } onCompletion: { result in
                viewModel.handleAppleCompletion(result)
            }
            .signInWithAppleButtonStyle(.black)
            .frame(height: 50)
            .clipShape(RoundedRectangle(cornerRadius: AppRadius.md))

            GoogleSignInButton {
                viewModel.signInWithGoogle()
            }

            dividerWithText("or")

            Button {
                viewModel.continueWithEmail()
            } label: {
                Text("Log In with Email")
                    .font(AppFonts.headline)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
            }
            .buttonStyle(.bordered)
            .tint(AppColors.textPrimary)
        }
        .padding(.horizontal, AppSpacing.lg)
    }

    private var signUpLink: some View {
        HStack(spacing: AppSpacing.xs) {
            Text("Don't have an account?")
                .foregroundStyle(AppColors.textSecondary)
            Button("Sign Up") {
                viewModel.goToSignUp()
            }
            .fontWeight(.semibold)
        }
        .font(AppFonts.caption)
        .padding(.top, AppSpacing.sm)
    }

    private func dividerWithText(_ text: String) -> some View {
        HStack(spacing: AppSpacing.sm) {
            VStack { Divider() }
            Text(text)
                .font(AppFonts.caption)
                .foregroundStyle(AppColors.textSecondary)
            VStack { Divider() }
        }
    }
}

#Preview {
    WelcomeView()
}
