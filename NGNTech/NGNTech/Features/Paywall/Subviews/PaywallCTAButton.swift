//
//  PaywallCTAButton.swift
//  NGNTech
//

import SwiftUI

struct PaywallCTAButton: View {

    let title: String
    let isLoading: Bool
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            ZStack {
                Text(title)
                    .font(AppFont.cta)
                    .foregroundStyle(AppColor.textOnPrimary)
                    .opacity(isLoading ? 0 : 1)

                if isLoading {
                    ProgressView()
                        .progressViewStyle(.circular)
                        .tint(AppColor.textOnPrimary)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(AppColor.primary)
            .clipShape(RoundedRectangle(cornerRadius: AppMetrics.buttonCornerRadius))
            .scaleEffect(isPressed ? 0.97 : 1.0)
            .opacity(isLoading ? 0.85 : 1.0)
        }
        .buttonStyle(.plain)
        .disabled(isLoading)
        .pressEvents(
            onPress: {
                guard !isLoading else { return }
                withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) {
                    isPressed = true
                }
            },
            onRelease: {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    isPressed = false
                }
            }
        )
        .animation(.easeInOut(duration: 0.2), value: isLoading)
    }
}
