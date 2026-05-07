//
//  PaywallAdvantageRow.swift
//  NGNTech
//

import SwiftUI

struct PaywallAdvantageRow: View {

    let assetName: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(assetName)
                .resizable()
                .scaledToFit()
                .frame(
                    width: AppMetrics.advantageIconSize,
                    height: AppMetrics.advantageIconSize
                )
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 0) {
                Text(title)
                    .font(AppFont.advantageTitle)
                    .foregroundStyle(AppColor.textPrimary)
                Text(subtitle)
                    .font(AppFont.advantageBody)
                    .foregroundStyle(AppColor.textSecondary)
            }

            Spacer(minLength: 0)
        }
    }
}
