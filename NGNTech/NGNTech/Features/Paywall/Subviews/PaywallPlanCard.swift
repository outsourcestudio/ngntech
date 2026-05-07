//
//  PaywallPlanCard.swift
//  NGNTech
//

import SwiftUI

struct PaywallPlanCard: View {

    let plan: SubscriptionPlan
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 8) {
                selectorIcon

                VStack(alignment: .leading, spacing: 2) {
                    titleRow
                    captionRow
                }

                Spacer(minLength: 8)

                Text(plan.price)
                    .font(AppFont.priceMain)
                    .foregroundStyle(AppColor.textPrimary)
            }
            .padding(12)
            .background(AppColor.cardBackground)
            .overlay(
                RoundedRectangle(cornerRadius: AppMetrics.cardCornerRadius)
                    .stroke(
                        isSelected ? AppColor.primary : Color.clear,
                        lineWidth: AppMetrics.cardBorderWidth
                    )
            )
            .clipShape(RoundedRectangle(cornerRadius: AppMetrics.cardCornerRadius))
        }
        .buttonStyle(.plain)
    }

    private var selectorIcon: some View {
        Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
            .font(.system(size: AppMetrics.selectorSize))
            .foregroundStyle(isSelected ? AppColor.primary : AppColor.textSecondary.opacity(0.5))
            .frame(width: AppMetrics.selectorSize, height: AppMetrics.selectorSize)
    }

    private var titleRow: some View {
        HStack(spacing: 8) {
            Text(plan.title)
                .font(AppFont.priceMain)
                .foregroundStyle(AppColor.textPrimary)

            if plan.hasBestValueBadge {
                Text("BEST VALUE")
                    .font(AppFont.chip)
                    .foregroundStyle(AppColor.textOnPrimary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(AppColor.success)
                    .clipShape(RoundedRectangle(cornerRadius: AppMetrics.chipCornerRadius))
            }
        }
    }

    @ViewBuilder
    private var captionRow: some View {
        if let savings = plan.savingsLabel {
            HStack(spacing: 8) {
                Text(plan.caption)
                    .font(AppFont.priceMeta)
                    .foregroundStyle(AppColor.textSecondary)

                Rectangle()
                    .fill(AppColor.textSecondary.opacity(0.4))
                    .frame(width: 1, height: 12)

                Text(savings)
                    .font(AppFont.priceMeta)
                    .foregroundStyle(AppColor.textSecondary)
            }
        } else {
            Text(plan.caption)
                .font(AppFont.priceMeta)
                .foregroundStyle(AppColor.textSecondary)
        }
    }
}
