//
//  PaywallCloseButton.swift
//  NGNTech
//

import SwiftUI

struct PaywallCloseButton: View {

    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(Color.black.opacity(0.5))
                Image(systemName: "xmark")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .frame(
                width: AppMetrics.closeButtonSize,
                height: AppMetrics.closeButtonSize
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Close")
    }
}
