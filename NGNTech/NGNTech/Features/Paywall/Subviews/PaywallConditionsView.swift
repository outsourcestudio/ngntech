//
//  PaywallConditionsView.swift
//  NGNTech
//

import SwiftUI

struct PaywallConditionsView: View {
    var body: some View {
        VStack(spacing: 0) {
            Text("Auto-renews at the price above until canceled in Settings")
            Text("Cancel at least 24h before renewal.")
        }
        .font(AppFont.conditions)
        .foregroundStyle(AppColor.textSecondary)
        .multilineTextAlignment(.center)
    }
}
