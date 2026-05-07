//
//  PaywallTitleView.swift
//  NGNTech
//

import SwiftUI

struct PaywallTitleView: View {
    var body: some View {
        VStack(spacing: 4) {
            Text("Premium Bricks")
                .font(AppFont.title)
                .foregroundStyle(AppColor.textTitle)
                .multilineTextAlignment(.center)

            Text("A curated crate of LEGO pieces, delivered to your door every month.")
                .font(AppFont.subtitle)
                .foregroundStyle(AppColor.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity)
    }
}
