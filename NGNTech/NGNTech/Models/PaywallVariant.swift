//
//  PaywallVariant.swift
//  NGNTech
//

import Foundation

enum PaywallVariant: Int, CaseIterable {
    case a = 0
    case b = 1

    var defaultPlan: SubscriptionPlan {
        switch self {
        case .a: return .monthly
        case .b: return .yearly
        }
    }

    var ctaTitle: String {
        switch self {
        case .a: return "Start Free Trial"
        case .b: return "Continue"
        }
    }

    var next: PaywallVariant {
        self == .a ? .b : .a
    }
}
