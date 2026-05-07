//
//  PaywallTermsBar.swift
//  NGNTech
//

import SwiftUI

struct PaywallTermsBar: View {

    let isRestoring: Bool
    let onRestore: () -> Void
    let onLegal: (LegalLink) -> Void

    var body: some View {
        HStack(spacing: 8) {
            PaywallRestoreButton(isRestoring: isRestoring, action: onRestore)

            legalButton(.terms)
            legalButton(.privacy)
        }
        .frame(maxWidth: .infinity)
    }

    private func legalButton(_ link: LegalLink) -> some View {
        Button(action: { onLegal(link) }) {
            Text(link.title)
                .font(AppFont.link)
                .foregroundStyle(AppColor.primary)
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
    }
}
