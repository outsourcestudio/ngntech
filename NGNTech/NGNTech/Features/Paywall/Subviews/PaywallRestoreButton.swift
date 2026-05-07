//
//  PaywallRestoreButton.swift
//  NGNTech
//

import SwiftUI

struct PaywallRestoreButton: View {

    let isRestoring: Bool
    let action: () -> Void

    var body: some View {
        ZStack {
            if isRestoring {
                ProgressView()
                    .progressViewStyle(.circular)
                    .controlSize(.small)
                    .tint(AppColor.primary)
            } else {
                Button(action: action) {
                    Text("Restore Purchases")
                        .font(AppFont.link)
                        .foregroundStyle(AppColor.primary)
                }
                .buttonStyle(.plain)
            }
        }
        .frame(minHeight: 26)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .animation(.easeInOut(duration: 0.2), value: isRestoring)
    }
}
