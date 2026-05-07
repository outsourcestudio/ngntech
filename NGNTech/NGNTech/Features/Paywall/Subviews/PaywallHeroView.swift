//
//  PaywallHeroView.swift
//  NGNTech
//

import SwiftUI

struct PaywallHeroView: View {

    let height: CGFloat
    let gradientHeight: CGFloat

    var body: some View {
        Image("paywall-hero")
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .clipped()
            .colorMultiply(AppColor.background)
            .overlay(alignment: .bottom) {
                LinearGradient(
                    colors: [
                        AppColor.background.opacity(0),
                        AppColor.background
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: gradientHeight)
                .allowsHitTesting(false)
            }
    }
}
