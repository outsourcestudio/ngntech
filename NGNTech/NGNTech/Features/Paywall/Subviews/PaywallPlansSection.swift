//
//  PaywallPlansSection.swift
//  NGNTech
//

import SwiftUI

struct PaywallPlansSection: View {

    let selectedPlan: SubscriptionPlan
    let onSelect: (SubscriptionPlan) -> Void

    var body: some View {
        VStack(spacing: 8) {
            ForEach(SubscriptionPlan.allCases) { plan in
                PaywallPlanCard(
                    plan: plan,
                    isSelected: plan == selectedPlan,
                    onTap: { onSelect(plan) }
                )
            }
        }
    }
}
