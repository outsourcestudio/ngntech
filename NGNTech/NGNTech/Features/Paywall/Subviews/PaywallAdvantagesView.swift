//
//  PaywallAdvantagesView.swift
//  NGNTech
//

import SwiftUI

struct PaywallAdvantagesView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            PaywallAdvantageRow(
                assetName: "icon-curated",
                title: "500+ curated pieces",
                subtitle: "Hand-picked for each build set"
            )
            PaywallAdvantageRow(
                assetName: "icon-shipping",
                title: "Free shipping, monthly",
                subtitle: "New crate at your door every month"
            )
            PaywallAdvantageRow(
                assetName: "icon-guides",
                title: "Exclusive build guides",
                subtitle: "Step-by-step in the companion app"
            )
            PaywallAdvantageRow(
                assetName: "icon-cancel",
                title: "Cancel anytime",
                subtitle: "No questions, no fees"
            )
        }
    }
}
